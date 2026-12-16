/* Gjeneruar nga alpha/tools/schema-sync/krahaso.py: skema DRAFT -> AVEC.
   Nuk fshin te dhena: modulet e teperta kalojne ne skemen [hequr], tabelat/kolonat/indekset e teperta mbeten.
   Run: sqlcmd -S localhost\SQL2017 -d AVEC -C -f 65001 -i <ky skript> -o <log>   (pa -b) */
SET NOCOUNT ON;
GO
IF DB_NAME() <> N'AVEC' BEGIN RAISERROR('Ky skript eshte per AVEC.', 20, 1) WITH LOG; END
GO
IF SCHEMA_ID(N'hequr') IS NULL EXEC('CREATE SCHEMA [hequr]');
GO
-- 1. module qe burimi nuk i ka -> [hequr]
IF OBJECT_ID(N'dbo.PRC_RAP_FATURA_kevi') IS NOT NULL AND OBJECT_ID(N'hequr.PRC_RAP_FATURA_kevi') IS NULL ALTER SCHEMA [hequr] TRANSFER [dbo].[PRC_RAP_FATURA_kevi];
GO
IF OBJECT_ID(N'dbo.PRC_RAP_MAGAZINAREGJISTRIPERMBLEDHES_6.6.1.1') IS NOT NULL AND OBJECT_ID(N'hequr.PRC_RAP_MAGAZINAREGJISTRIPERMBLEDHES_6.6.1.1') IS NULL ALTER SCHEMA [hequr] TRANSFER [dbo].[PRC_RAP_MAGAZINAREGJISTRIPERMBLEDHES_6.6.1.1];
GO
IF OBJECT_ID(N'dbo.PivotGrid_Old2') IS NOT NULL AND OBJECT_ID(N'hequr.PivotGrid_Old2') IS NULL ALTER SCHEMA [hequr] TRANSFER [dbo].[PivotGrid_Old2];
GO
IF OBJECT_ID(N'dbo.PivotGrid_kevi') IS NOT NULL AND OBJECT_ID(N'hequr.PivotGrid_kevi') IS NULL ALTER SCHEMA [hequr] TRANSFER [dbo].[PivotGrid_kevi];
GO
IF OBJECT_ID(N'dbo.PivotGrid_old') IS NOT NULL AND OBJECT_ID(N'hequr.PivotGrid_old') IS NULL ALTER SCHEMA [hequr] TRANSFER [dbo].[PivotGrid_old];
GO
IF OBJECT_ID(N'dbo.PivotGrid_old3') IS NOT NULL AND OBJECT_ID(N'hequr.PivotGrid_old3') IS NULL ALTER SCHEMA [hequr] TRANSFER [dbo].[PivotGrid_old3];
GO
IF OBJECT_ID(N'dbo.kthePerdoruesLicence') IS NOT NULL AND OBJECT_ID(N'hequr.kthePerdoruesLicence') IS NULL ALTER SCHEMA [hequr] TRANSFER [dbo].[kthePerdoruesLicence];
GO
IF OBJECT_ID(N'dbo.prc_Integrim_CardlexoKlientPasDatesSeFundit') IS NOT NULL AND OBJECT_ID(N'hequr.prc_Integrim_CardlexoKlientPasDatesSeFundit') IS NULL ALTER SCHEMA [hequr] TRANSFER [dbo].[prc_Integrim_CardlexoKlientPasDatesSeFundit];
GO
IF OBJECT_ID(N'dbo.prc_Integrim_importEtopUpVod') IS NOT NULL AND OBJECT_ID(N'hequr.prc_Integrim_importEtopUpVod') IS NULL ALTER SCHEMA [hequr] TRANSFER [dbo].[prc_Integrim_importEtopUpVod];
GO
IF OBJECT_ID(N'dbo.prc_Integrim_importRBS') IS NOT NULL AND OBJECT_ID(N'hequr.prc_Integrim_importRBS') IS NULL ALTER SCHEMA [hequr] TRANSFER [dbo].[prc_Integrim_importRBS];
GO
IF OBJECT_ID(N'dbo.prc_Integrim_kthePolitikatEKartaveTeKlientit') IS NOT NULL AND OBJECT_ID(N'hequr.prc_Integrim_kthePolitikatEKartaveTeKlientit') IS NULL ALTER SCHEMA [hequr] TRANSFER [dbo].[prc_Integrim_kthePolitikatEKartaveTeKlientit];
GO
IF OBJECT_ID(N'dbo.prc_Integrim_lexoArtikujGjendjePaDetajimeMagPasDatesSeFundit') IS NOT NULL AND OBJECT_ID(N'hequr.prc_Integrim_lexoArtikujGjendjePaDetajimeMagPasDatesSeFundit') IS NULL ALTER SCHEMA [hequr] TRANSFER [dbo].[prc_Integrim_lexoArtikujGjendjePaDetajimeMagPasDatesSeFundit];
GO
IF OBJECT_ID(N'dbo.prc_Integrim_merrPunesimeTePamareSipasIDCard') IS NOT NULL AND OBJECT_ID(N'hequr.prc_Integrim_merrPunesimeTePamareSipasIDCard') IS NULL ALTER SCHEMA [hequr] TRANSFER [dbo].[prc_Integrim_merrPunesimeTePamareSipasIDCard];
GO
IF OBJECT_ID(N'dbo.prc_Integrim_updateFileVezhguarTeImportuar') IS NOT NULL AND OBJECT_ID(N'hequr.prc_Integrim_updateFileVezhguarTeImportuar') IS NULL ALTER SCHEMA [hequr] TRANSFER [dbo].[prc_Integrim_updateFileVezhguarTeImportuar];
GO
IF OBJECT_ID(N'dbo.prc_RaportetAll_NodeSipasTeDrejtave_old') IS NOT NULL AND OBJECT_ID(N'hequr.prc_RaportetAll_NodeSipasTeDrejtave_old') IS NULL ALTER SCHEMA [hequr] TRANSFER [dbo].[prc_RaportetAll_NodeSipasTeDrejtave_old];
GO
IF OBJECT_ID(N'dbo.prc_T_ARTIKULLI_merrArtikullLikeKodPershkKodbarEShpejt_1') IS NOT NULL AND OBJECT_ID(N'hequr.prc_T_ARTIKULLI_merrArtikullLikeKodPershkKodbarEShpejt_1') IS NULL ALTER SCHEMA [hequr] TRANSFER [dbo].[prc_T_ARTIKULLI_merrArtikullLikeKodPershkKodbarEShpejt_1];
GO
IF OBJECT_ID(N'dbo.prc_T_ARTIKULLI_merrArtikullLikeKodPershkKodbarEShpejt_2') IS NOT NULL AND OBJECT_ID(N'hequr.prc_T_ARTIKULLI_merrArtikullLikeKodPershkKodbarEShpejt_2') IS NULL ALTER SCHEMA [hequr] TRANSFER [dbo].[prc_T_ARTIKULLI_merrArtikullLikeKodPershkKodbarEShpejt_2];
GO
IF OBJECT_ID(N'dbo.prc_T_ARTIKULLI_merrArtikullLikeKodPershkKodbarEShpejt_3') IS NOT NULL AND OBJECT_ID(N'hequr.prc_T_ARTIKULLI_merrArtikullLikeKodPershkKodbarEShpejt_3') IS NULL ALTER SCHEMA [hequr] TRANSFER [dbo].[prc_T_ARTIKULLI_merrArtikullLikeKodPershkKodbarEShpejt_3];
GO
IF OBJECT_ID(N'dbo.prc_T_ARTIKULLI_merrArtikullLikeKodPershkKodbarEShpejt_4') IS NOT NULL AND OBJECT_ID(N'hequr.prc_T_ARTIKULLI_merrArtikullLikeKodPershkKodbarEShpejt_4') IS NULL ALTER SCHEMA [hequr] TRANSFER [dbo].[prc_T_ARTIKULLI_merrArtikullLikeKodPershkKodbarEShpejt_4];
GO
IF OBJECT_ID(N'dbo.prc_T_ARTIKULLI_merrArtikullLikeKodPershkKodbarEShpejt_Fast') IS NOT NULL AND OBJECT_ID(N'hequr.prc_T_ARTIKULLI_merrArtikullLikeKodPershkKodbarEShpejt_Fast') IS NULL ALTER SCHEMA [hequr] TRANSFER [dbo].[prc_T_ARTIKULLI_merrArtikullLikeKodPershkKodbarEShpejt_Fast];
GO
IF OBJECT_ID(N'dbo.prc_T_ARTIKULLI_merrArtikullLikeKodPershkKodbarEShpejt_old') IS NOT NULL AND OBJECT_ID(N'hequr.prc_T_ARTIKULLI_merrArtikullLikeKodPershkKodbarEShpejt_old') IS NULL ALTER SCHEMA [hequr] TRANSFER [dbo].[prc_T_ARTIKULLI_merrArtikullLikeKodPershkKodbarEShpejt_old];
GO
IF OBJECT_ID(N'dbo.prc_T_ARTIKULLI_merrArtikullSipasNdermarjesAndAutorizimPerLupeArtikulli_old') IS NOT NULL AND OBJECT_ID(N'hequr.prc_T_ARTIKULLI_merrArtikullSipasNdermarjesAndAutorizimPerLupeArtikulli_old') IS NULL ALTER SCHEMA [hequr] TRANSFER [dbo].[prc_T_ARTIKULLI_merrArtikullSipasNdermarjesAndAutorizimPerLupeArtikulli_old];
GO
IF OBJECT_ID(N'dbo.prc_T_ARTIKULLI_merrArtikullSipasNdermarjesAndAutorizimPerLupeArtikulli_old1') IS NOT NULL AND OBJECT_ID(N'hequr.prc_T_ARTIKULLI_merrArtikullSipasNdermarjesAndAutorizimPerLupeArtikulli_old1') IS NULL ALTER SCHEMA [hequr] TRANSFER [dbo].[prc_T_ARTIKULLI_merrArtikullSipasNdermarjesAndAutorizimPerLupeArtikulli_old1];
GO
IF OBJECT_ID(N'dbo.prc_T_BANKA_ktheArkeBankeSipasKoditIdNdermarrjes') IS NOT NULL AND OBJECT_ID(N'hequr.prc_T_BANKA_ktheArkeBankeSipasKoditIdNdermarrjes') IS NULL ALTER SCHEMA [hequr] TRANSFER [dbo].[prc_T_BANKA_ktheArkeBankeSipasKoditIdNdermarrjes];
GO
IF OBJECT_ID(N'dbo.prc_T_DETAJIMARTIKULLI_merrDetajimeSipasArtikullitNdermarrjesDheLlojit_old') IS NOT NULL AND OBJECT_ID(N'hequr.prc_T_DETAJIMARTIKULLI_merrDetajimeSipasArtikullitNdermarrjesDheLlojit_old') IS NULL ALTER SCHEMA [hequr] TRANSFER [dbo].[prc_T_DETAJIMARTIKULLI_merrDetajimeSipasArtikullitNdermarrjesDheLlojit_old];
GO
IF OBJECT_ID(N'dbo.prc_T_GRIDATRUPI_ktheGridenKonfigurimitKomponentesSipasGridesOld') IS NOT NULL AND OBJECT_ID(N'hequr.prc_T_GRIDATRUPI_ktheGridenKonfigurimitKomponentesSipasGridesOld') IS NULL ALTER SCHEMA [hequr] TRANSFER [dbo].[prc_T_GRIDATRUPI_ktheGridenKonfigurimitKomponentesSipasGridesOld];
GO
IF OBJECT_ID(N'dbo.prc_T_GRIDATRUPI_ktheGridenKonfigurimitKomponentes_old1') IS NOT NULL AND OBJECT_ID(N'hequr.prc_T_GRIDATRUPI_ktheGridenKonfigurimitKomponentes_old1') IS NULL ALTER SCHEMA [hequr] TRANSFER [dbo].[prc_T_GRIDATRUPI_ktheGridenKonfigurimitKomponentes_old1];
GO
IF OBJECT_ID(N'dbo.prc_T_KARTA_merrSipasNdermarrjesALL_old') IS NOT NULL AND OBJECT_ID(N'hequr.prc_T_KARTA_merrSipasNdermarrjesALL_old') IS NULL ALTER SCHEMA [hequr] TRANSFER [dbo].[prc_T_KARTA_merrSipasNdermarrjesALL_old];
GO
IF OBJECT_ID(N'dbo.prc_T_KOKASHITJE_merrKokaShitjeDT_old') IS NOT NULL AND OBJECT_ID(N'hequr.prc_T_KOKASHITJE_merrKokaShitjeDT_old') IS NULL ALTER SCHEMA [hequr] TRANSFER [dbo].[prc_T_KOKASHITJE_merrKokaShitjeDT_old];
GO
IF OBJECT_ID(N'dbo.prc_T_KOKASHITJE_merrKokaShitjeDT_old1') IS NOT NULL AND OBJECT_ID(N'hequr.prc_T_KOKASHITJE_merrKokaShitjeDT_old1') IS NULL ALTER SCHEMA [hequr] TRANSFER [dbo].[prc_T_KOKASHITJE_merrKokaShitjeDT_old1];
GO
IF OBJECT_ID(N'dbo.prc_T_KOKASHITJE_merrKokaShitjeDT_old2') IS NOT NULL AND OBJECT_ID(N'hequr.prc_T_KOKASHITJE_merrKokaShitjeDT_old2') IS NULL ALTER SCHEMA [hequr] TRANSFER [dbo].[prc_T_KOKASHITJE_merrKokaShitjeDT_old2];
GO
IF OBJECT_ID(N'dbo.prc_T_KOKASHITJE_merrKokaShitjeDT_tempTable') IS NOT NULL AND OBJECT_ID(N'hequr.prc_T_KOKASHITJE_merrKokaShitjeDT_tempTable') IS NULL ALTER SCHEMA [hequr] TRANSFER [dbo].[prc_T_KOKASHITJE_merrKokaShitjeDT_tempTable];
GO
IF OBJECT_ID(N'dbo.prc_T_KOKASHITJE_merrKokaShitjeTePaLikuiduara_old') IS NOT NULL AND OBJECT_ID(N'hequr.prc_T_KOKASHITJE_merrKokaShitjeTePaLikuiduara_old') IS NULL ALTER SCHEMA [hequr] TRANSFER [dbo].[prc_T_KOKASHITJE_merrKokaShitjeTePaLikuiduara_old];
GO
IF OBJECT_ID(N'dbo.prc_T_TEMP_KODBARE_ins') IS NOT NULL AND OBJECT_ID(N'hequr.prc_T_TEMP_KODBARE_ins') IS NULL ALTER SCHEMA [hequr] TRANSFER [dbo].[prc_T_TEMP_KODBARE_ins];
GO
IF OBJECT_ID(N'dbo.prc_T_USERTRACK_sel_perGRIDmeLicenCe') IS NOT NULL AND OBJECT_ID(N'hequr.prc_T_USERTRACK_sel_perGRIDmeLicenCe') IS NULL ALTER SCHEMA [hequr] TRANSFER [dbo].[prc_T_USERTRACK_sel_perGRIDmeLicenCe];
GO
IF OBJECT_ID(N'dbo.prc_WINLINE_EVO_MERRBODY') IS NOT NULL AND OBJECT_ID(N'hequr.prc_WINLINE_EVO_MERRBODY') IS NULL ALTER SCHEMA [hequr] TRANSFER [dbo].[prc_WINLINE_EVO_MERRBODY];
GO
IF OBJECT_ID(N'dbo.prc_WINLINE_EVO_MERRHEADER') IS NOT NULL AND OBJECT_ID(N'hequr.prc_WINLINE_EVO_MERRHEADER') IS NULL ALTER SCHEMA [hequr] TRANSFER [dbo].[prc_WINLINE_EVO_MERRHEADER];
GO
IF OBJECT_ID(N'dbo.sp_BlitzCache') IS NOT NULL AND OBJECT_ID(N'hequr.sp_BlitzCache') IS NULL ALTER SCHEMA [hequr] TRANSFER [dbo].[sp_BlitzCache];
GO
IF OBJECT_ID(N'dbo.sp_BlitzFirst') IS NOT NULL AND OBJECT_ID(N'hequr.sp_BlitzFirst') IS NULL ALTER SCHEMA [hequr] TRANSFER [dbo].[sp_BlitzFirst];
GO
IF OBJECT_ID(N'dbo.sp_BlitzIndex') IS NOT NULL AND OBJECT_ID(N'hequr.sp_BlitzIndex') IS NULL ALTER SCHEMA [hequr] TRANSFER [dbo].[sp_BlitzIndex];
GO
IF OBJECT_ID(N'dbo.sp_BlitzWho') IS NOT NULL AND OBJECT_ID(N'hequr.sp_BlitzWho') IS NULL ALTER SCHEMA [hequr] TRANSFER [dbo].[sp_BlitzWho];
GO
IF OBJECT_ID(N'dbo.Get_KostoArtikulliFifo_old') IS NOT NULL AND OBJECT_ID(N'hequr.Get_KostoArtikulliFifo_old') IS NULL ALTER SCHEMA [hequr] TRANSFER [dbo].[Get_KostoArtikulliFifo_old];
GO
-- 3. tabela te reja
IF OBJECT_ID(N'dbo.TABLTEMP', 'U') IS NULL
CREATE TABLE [dbo].[TABLTEMP] (
    [IDDETAJIMI2] int NULL,
    [sasiaTotal] float NULL,
    [DTKRIJIMI] varchar(100) COLLATE SQL_Latin1_General_CP1_CI_AS NULL
);
GO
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
IF OBJECT_ID(N'dbo.T_TEMPKOKASHITJE', 'U') IS NULL
CREATE TABLE [dbo].[T_TEMPKOKASHITJE] (
    [IDIMPORTSHITJE] int IDENTITY(1,1) NOT NULL,
    [DTIMPORTI] datetime NULL DEFAULT (getdate()),
    [Nenkategoria] varchar(100) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
    [Id Shitje Koka] varchar(500) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL,
    [Lloj Dokumenti] varchar(100) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
    [Klient/Furnitori] varchar(100) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
    [Kod Ndermarrje] varchar(100) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL,
    [Date Dokumenti] datetime NULL,
    [Nr Dokumenti] varchar(100) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
    [Numer Serial] varchar(100) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
    [Agjent Shitje 1] varchar(100) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
    [Menyre Pagese] varchar(100) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
    [Total Zbritje] float NULL,
    [Pershkrimi] varchar(100) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
    [Dege Administrative] varchar(100) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
    [Transportues] varchar(100) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
    [STATUSIMPORTI] int NULL DEFAULT ((0)),
    [DTLEXIMI] datetime NULL
);
GO
IF OBJECT_ID(N'dbo.T_TEMPTRUPISHITJE', 'U') IS NULL
CREATE TABLE [dbo].[T_TEMPTRUPISHITJE] (
    [IDIMPORTTRUPISHITJE] int IDENTITY(1,1) NOT NULL,
    [Lloji] varchar(100) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
    [Kodi] varchar(100) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
    [Njesia] varchar(100) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
    [Sasia] float NULL,
    [Cmimi] float NULL,
    [Vlefta pa TVSH] float NULL,
    [TVSH] varchar(100) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
    [Vlefta me TVSH] float NULL,
    [Magazina] varchar(100) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
    [Zbritje Analitike] float NULL,
    [Id Shitje Koka] varchar(500) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL,
    [IdRreshtiShitje] varchar(100) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
    [Zbritje vlere] float NULL,
    [Cmimi me Tvsh] float NULL
);
GO
IF OBJECT_ID(N'dbo.t_temp_punonjes', 'U') IS NULL
CREATE TABLE [dbo].[t_temp_punonjes] (
    [id] [T_AUTO_NUM] IDENTITY(1,1) NOT NULL,
    [idcard] [T_KOD_VAR] NULL,
    [firstname] [T_KOD_VAR] NULL,
    [lastname] [T_KOD_VAR] NULL,
    [fathername] [T_KOD_VAR] NULL,
    [birthday] [T_DATE] NULL,
    [gender] [T_KOD_CHAR] NULL,
    [address] [T_PERSHKRIM] NULL,
    [address_city] [T_KOD_VAR] NULL,
    [njesia] [T_KOD_VAR] NULL,
    [grada] [T_KOD_VAR] NULL,
    [modified_datetime] [T_DATE] NULL,
    [statuswebi] [T_BOOLEAN] NULL,
    [dtmarrWebi] [T_DATE] NULL
);
GO
-- 4. kolona
IF COL_LENGTH(N'dbo.T_KOKASHITJE', N'TEDHENAPERPROJEKTIN') IS NULL ALTER TABLE [dbo].[T_KOKASHITJE] ADD [TEDHENAPERPROJEKTIN] varchar(max) COLLATE SQL_Latin1_General_CP1_CI_AS NULL;
GO
IF COL_LENGTH(N'dbo.T_KOKASHITJEHISTORIK', N'TEDHENAPERPROJEKTIN') IS NULL ALTER TABLE [dbo].[T_KOKASHITJEHISTORIK] ADD [TEDHENAPERPROJEKTIN] varchar(max) COLLATE SQL_Latin1_General_CP1_CI_AS NULL;
GO
IF COL_LENGTH(N'dbo.T_LICENCA', N'kodicrm') IS NULL ALTER TABLE [dbo].[T_LICENCA] ADD [kodicrm] [T_PERSHKRIM] NULL;
GO
IF COL_LENGTH(N'dbo.T_PERDORUESI_LICENCAT', N'IDPERDORUESI') IS NULL ALTER TABLE [dbo].[T_PERDORUESI_LICENCAT] ADD [IDPERDORUESI] int NULL;
GO
ALTER TABLE [dbo].[ImportKF] ALTER COLUMN [Adresa] varchar(50) COLLATE SQL_Latin1_General_CP1_CI_AS NULL;
GO
ALTER TABLE [dbo].[T_ARTIKULLIPERBERES] ALTER COLUMN [DTNDRYSHIMI] [T_DATE] NULL;
GO
ALTER TABLE [dbo].[T_LICENCA] ALTER COLUMN [NRNDERMARJESH] [T_KOD_NUM] NULL;
GO
ALTER TABLE [dbo].[T_LICENCA] ALTER COLUMN [NRPERDORUESISH] [T_KOD_NUM] NULL;
GO
-- 5. indekse (PK/UQ te parat)
ALTER TABLE [dbo].[t_temp_punonjes] ADD CONSTRAINT [pk_t_temp_punonjes] PRIMARY KEY CLUSTERED ([id]);
GO
ALTER TABLE [dbo].[T_TEMPKOKASHITJE] ADD CONSTRAINT [Unique_IdShitjeKokaT_TEMPKOKASHITJE] UNIQUE NONCLUSTERED ([Id Shitje Koka]);
GO
IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE object_id = OBJECT_ID(N'dbo.T_KLIENTFURNITOR') AND name = N'INDEX_T_KLIENTFURNITOR_LLOJIKF')
    CREATE NONCLUSTERED INDEX [INDEX_T_KLIENTFURNITOR_LLOJIKF] ON [dbo].[T_KLIENTFURNITOR] ([LLOJIKF]);
GO
IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE object_id = OBJECT_ID(N'dbo.T_KOKAMAGAZINA') AND name = N'T_KOKAMAGAZINA_IDKONFIGAMBJENTE_04122018')
    CREATE NONCLUSTERED INDEX [T_KOKAMAGAZINA_IDKONFIGAMBJENTE_04122018] ON [dbo].[T_KOKAMAGAZINA] ([IDSTATUSDOK],[IDNDERMVIT],[IDLLOJDOKUMENTIMAGAZINE],[DTDOK]) INCLUDE ([IDKONFIGAMBJENTE]);
GO
IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE object_id = OBJECT_ID(N'dbo.T_TRUPIMAGAZINA') AND name = N'ind20150202_1')
    CREATE NONCLUSTERED INDEX [ind20150202_1] ON [dbo].[T_TRUPIMAGAZINA] ([IDSTATUSDOK],[DATA]) INCLUDE ([IDARTIKULL],[IDKOKAMAGAZINA],[KOEFICENTI],[SASIA],[SHENJA],[VLEFTA]);
GO
IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE object_id = OBJECT_ID(N'dbo.T_TRUPIMAGAZINA') AND name = N'Index_TrupiMagazine_OnKonvertimUD')
    CREATE NONCLUSTERED INDEX [Index_TrupiMagazine_OnKonvertimUD] ON [dbo].[T_TRUPIMAGAZINA] ([IDTRUPIKONVERTIMUD]) INCLUDE ([IDKOKAMAGAZINA]);
GO
-- 6. FK dhe check (WITH NOCHECK: nuk kontrollohen rreshtat ekzistues)
IF OBJECT_ID(N'dbo.FK__T_TRUPISHI__TVSH__T_TRUPISHITJE__TVSH') IS NULL ALTER TABLE [dbo].[T_TRUPISHITJE] WITH NOCHECK ADD CONSTRAINT [FK__T_TRUPISHI__TVSH__T_TRUPISHITJE__TVSH] FOREIGN KEY ([TVSH]) REFERENCES [dbo].[T_TAKSAT] ([IDTAKSA]);
GO
-- 7. module (tekst i plote nga burimi)
IF OBJECT_ID(N'dbo.DecryptData') IS NOT NULL DROP FUNCTION [dbo].[DecryptData];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE FUNCTION [dbo].[DecryptData] 
(
	@Data AS VARBINARY(8000),
	@Salt AS VARBINARY(128)

	
)
RETURNS VARCHAR(8000)
AS
BEGIN
DECLARE @decryptData  VARCHAR(8000)
 SET @decryptData=(CONVERT(VARCHAR(8000),DECRYPTBYKEY( 
     @data, 1, HASHBYTES('SHA1',@Salt))))
 

	RETURN @decryptData

END
GO
IF OBJECT_ID(N'dbo.EncryptData') IS NOT NULL DROP FUNCTION [dbo].[EncryptData];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE FUNCTION [dbo].[EncryptData] 
 
(
	@Data as varchar(5000),
	@Salt as varbinary(128)

	
)
RETURNS varbinary(8000)
AS
BEGIN
declare @encryptData  varbinary(8000)

  set @encryptData=(select EncryptByKey(Key_GUID('Employee_key')
    , @Data, 1, HashBytes('SHA1',@Salt))
	)

	return @encryptData

END
GO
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
IF OBJECT_ID(N'dbo.PRC_RAP_FATURA') IS NOT NULL DROP PROCEDURE [dbo].[PRC_RAP_FATURA];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROCEDURE [dbo].[PRC_RAP_FATURA]
(
   @idfatura VARCHAR(20), 
   @idRaportDesign VARCHAR(20),
   @test BIT,
   @lidhur INT = 0
)
AS
BEGIN

DECLARE @TIMESTAMPFILLO DATETIME = GETDATE(); 
DECLARE @EXECTIME		DATETIME = GETDATE();

IF @test ='True'
    EXEC PRC_RAP_FORMATEPRINTIMI_TEST
ELSE
	
BEGIN
   DECLARE @SPNAME NVARCHAR(MAX) = ISNULL((	
   SELECT TOP 1 SPNAME 
   FROM	(
          SELECT IDRAPORTDESING, SPNAME
          FROM ( SELECT	IDRAPORTDESING, PERSHKRIM 
		         FROM T_RAPORTDESING 
	             UNION 
	             SELECT	FEMI.IDRAPORTDESING, PRINDI.PERSHKRIM 
				 FROM T_RAPORTDESING FEMI JOIN T_RAPORTDESING PRINDI ON FEMI.IDPRINDI = PRINDI.IDRAPORTDESING
               ) T_RAPORTDESING
          INNER JOIN (
         	           SELECT PERSHKRIMI = 'Format Shitje Sinani 4',                  SPNAME = 'PRC_RAP_FATURA_DEFAULT'	                UNION
         	           SELECT PERSHKRIMI = 'Format Shitje Sinani 2',                  SPNAME = 'PRC_RAP_FATURA_DEFAULT'	                UNION
         	           SELECT PERSHKRIMI = 'Format Preventiv1 Sinani',                SPNAME = 'PRC_RAP_FATURA_DEFAULT'	                UNION
         	           SELECT PERSHKRIMI = 'Fature shitje WAT',                       SPNAME = 'PRC_RAP_FATURA_DEFAULT'	                UNION
         	           SELECT PERSHKRIMI = 'Format shitje Electron',                  SPNAME = 'PRC_RAP_FATURA_DEFAULT'	                UNION
         	           SELECT PERSHKRIMI = 'Fature shitje Gemalker 2',                SPNAME = 'PRC_RAP_FATURA_GEMAKLER'                UNION	-- WSH-15006 
         	           SELECT PERSHKRIMI = 'Optika1',                                 SPNAME = 'PRC_RAP_FATURA_OPTIKA1'	                UNION	-- ALPHAWEB-9101
         	           SELECT PERSHKRIMI = 'Format Kerkese Blerje Vodafone',          SPNAME = 'PRC_RAP_FATURA_VOD_KerkeseShitjeBlerje' UNION
         	           SELECT PERSHKRIMI = 'Format Kerkese Shitje Vodafone',          SPNAME = 'PRC_RAP_FATURA_VOD_KerkeseShitjeBlerje' UNION 
         	           SELECT PERSHKRIMI = 'Fature Tatimore Shitje Vodafone Aparate', SPNAME = 'PRC_RAP_FATURA_VOD'                     UNION
         	           SELECT PERSHKRIMI = 'Fature Tatimore Shitje Vodafone',         SPNAME = 'PRC_RAP_FATURA_VOD_SHITJE'              UNION
         	           SELECT PERSHKRIMI = 'Packing_list_Delta',                      SPNAME = 'PRC_RAP_FATURA_shitjeGjirofarma'        UNION
					   SELECT PERSHKRIMI = 'Format shitje DAST',                      SPNAME = 'PRC_RAP_FATURA_KALKULIME_SPECIFIKE'     UNION
					   SELECT PERSHKRIMI = 'Format printimi Dast2',                   SPNAME = 'PRC_RAP_FATURA_KALKULIME_SPECIFIKE'     UNION
					   SELECT PERSHKRIMI = 'Fature tatimore shitje Degert new_2',     SPNAME = 'PRC_RAP_FATURA_KALKULIME_SPECIFIKE'     UNION
					   SELECT PERSHKRIMI = 'Fature Shitje Inel shpk',                 SPNAME = 'PRC_RAP_FATURA_KALKULIME_SPECIFIKE'     UNION
					   SELECT PERSHKRIMI = 'Format shitje IMB',                       SPNAME = 'PRC_RAP_FATURA_KALKULIME_SPECIFIKE'     UNION
					   SELECT PERSHKRIMI = 'Fature Shitje Fear SHPK' ,                SPNAME = 'PRC_RAP_FATURA_KALKULIME_SPECIFIKE'     UNION  
					   SELECT PERSHKRIMI = 'Fature shitje FEAR',					  SPNAME = 'PRC_RAP_FATURA_KALKULIME_SPECIFIKE'     UNION  
					   SELECT PERSHKRIMI = 'Fature shitje FEARSHPK',				  SPNAME = 'PRC_RAP_FATURA_KALKULIME_SPECIFIKE'     UNION  
					   SELECT PERSHKRIMI = 'Oferte shitje FEAR A5',					  SPNAME = 'PRC_RAP_FATURA_KALKULIME_SPECIFIKE'     UNION
					   SELECT PERSHKRIMI = 'Fature Shitje EZ',						  SPNAME = 'PRC_RAP_FATURA_KALKULIME_SPECIFIKE'     UNION
					   SELECT PERSHKRIMI = 'Fature Shitje Erozone 1.0',				  SPNAME = 'PRC_RAP_FATURA_KALKULIME_SPECIFIKE'     UNION
					   SELECT PERSHKRIMI = 'Oferte shitje FEAR',					  SPNAME = 'PRC_RAP_FATURA_KALKULIME_SPECIFIKE'     UNION
					   SELECT PERSHKRIMI = 'FEARSHPK',						          SPNAME = 'PRC_RAP_FATURA_KALKULIME_SPECIFIKE'     UNION
					   SELECT PERSHKRIMI = 'Urdher pune',                             SPNAME = 'PRC_RAP_FATURA_KALKULIME_SPECIFIKE'     UNION
                       SELECT PERSHKRIMI = 'Global',                                  SPNAME = 'PRC_RAP_FATURA_KALKULIME_SPECIFIKE'     UNION
                       SELECT PERSHKRIMI = 'Media Alert',                             SPNAME = 'PRC_RAP_FATURA_KALKULIME_SPECIFIKE'     UNION
                       SELECT PERSHKRIMI = 'Media Alert 2',                           SPNAME = 'PRC_RAP_FATURA_KALKULIME_SPECIFIKE'     UNION
                       SELECT PERSHKRIMI = 'Media Alert GRT',                         SPNAME = 'PRC_RAP_FATURA_KALKULIME_SPECIFIKE'     UNION
                       SELECT PERSHKRIMI = 'GRT_1_FTB_nga_FTSH_t_GRTs_29042020',      SPNAME = 'PRC_RAP_FATURA_KALKULIME_SPECIFIKE'     UNION					   
					   SELECT PERSHKRIMI = 'Format printimi A5- Gani Auto',           SPNAME = 'PRC_RAP_FATURA_DEFAULT'                 UNION 
					   SELECT PERSHKRIMI = 'Format shitje Electron2',                 SPNAME = 'PRC_RAP_FATURA_DEFAULT'
                     ) RapDefault ON T_RAPORTDESING.PERSHKRIM = RapDefault.PERSHKRIMI															
        
		 UNION ALL
         SELECT	IDRAPORTDESING, SPNAME = 'PRC_RAP_FATURA_ALBEL' 
         FROM ( SELECT IDRAPORTDESING, PERSHKRIM 
		        FROM T_RAPORTDESING 
	            UNION 
	            SELECT FEMI.IDRAPORTDESING, PRINDI.PERSHKRIM 
				FROM T_RAPORTDESING FEMI JOIN T_RAPORTDESING PRINDI ON FEMI.IDPRINDI = PRINDI.IDRAPORTDESING
              ) T_RAPORTDESING
         WHERE T_RAPORTDESING.PERSHKRIM LIKE 'TDS%'
         
		 UNION ALL
         SELECT	IDRAPORTDESING, SPNAME 
         FROM T_RAPORTDESING
         INNER JOIN (
	                  SELECT PERSHKRIMI = 'RaportetDs.RAP_SHITJE.Fatura.Rap_FatureShitje_PackingList',     SPNAME = 'PRC_RAP_FATURA_ArtikujProdhimi'					 UNION
	                  SELECT PERSHKRIMI = 'RaportetDs.RAP_SHITJE.Fatura.Rap_PPOR_ArtikujPg',               SPNAME = 'PRC_RAP_FATURA_ArtikujProdhimidhePerbere'			 UNION
	                  SELECT PERSHKRIMI = 'RaportetDs.RAP_SHITJE.Fatura.Rap_PPOR_ArtikujReceptura',        SPNAME = 'PRC_RAP_FATURA_ArtikujProdhimidhePerbereReceptura'	 UNION
	                  SELECT PERSHKRIMI = 'RaportetDs.RAP_SHITJE.Fatura.Rap_FormatEtiketatERecepturave',   SPNAME = 'PRC_RAP_FATURA_ArtikujTePerbereReceptura'	         UNION
	                  SELECT PERSHKRIMI = 'RaportetDs.RAP_SHITJE.Fatura.Rap_FormatShitjeModel16_SePDeFn_132055958505880257', SPNAME = 'PRC_RAP_FATURA_DEUTCHCOLOR_FODEC' UNION
                      SELECT PERSHKRIMI = 'RaportetDs.RAP_SHITJE.Fatura.Rap_FormatShitjeModel16_SePDeFn_132150031341661548', SPNAME = 'PRC_RAP_FATURA_DEUTCHCOLOR_FODEC' 
                    ) RapPersonalizuar ON T_RAPORTDESING.FILENAMEPORTRAIT = RapPersonalizuar.PERSHKRIMI
       ) Design
   WHERE IDRAPORTDESING = @idRaportDesign ), '')

PRINT 'MERR: SP te vecanta sipas design klient: ms(' + CAST(DATEDIFF (millisecond, @EXECTIME, GETDATE()) AS VARCHAR(200)) +')'; SET @EXECTIME = GETDATE()

IF @SPNAME <> ''
BEGIN
DECLARE @SPEXEC NVARCHAR(MAX) = N'exec '+ @SPNAME +' @idfaturaExec, @lidhurExec'
PRINT 'Ekzekutohet SP me emer : '+ @SPNAME
EXECUTE sp_executesql @SPEXEC, N'@idfaturaExec nvarchar(20), @lidhurExec int = 0', @idfaturaExec = @idfatura, @lidhurExec = @lidhur			
END

ELSE 

BEGIN	
DECLARE @MENYREPAGESE VARCHAR(20);
DECLARE @IDHISTORIK VARCHAR(20) = @idfatura;
IF(@lidhur = 1)
BEGIN
	SET @idfatura = (SELECT IDSHITJEKOKA FROM dbo.T_KOKASHITJEHISTORIK WHERE IDHISTORIK = @idfatura)
END
	
SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED		
BEGIN TRAN

DECLARE @DATA DATETIME;
DECLARE @IDNDERMARJE T_FOR_KEY; 
DECLARE @IDKONFIGAMBJENTE T_FOR_KEY

SELECT	@DATA = DTDOK, @IDNDERMARJE = IDNDERM, @IDKONFIGAMBJENTE = IDKONFIGAMBJENTE  
FROM	(
SELECT DTDOK, IDNDERM, IDKONFIGAMBJENTE FROM T_KOKASHITJE WHERE IDSHITJEKOKA = @idfatura  AND @lidhur = 0
UNION ALL 
SELECT DTDOK, IDNDERM, IDKONFIGAMBJENTE FROM T_KOKASHITJEHISTORIK WHERE ((IDSHITJEKOKA = @idfatura AND @lidhur = 0 AND @lidhur = LIDHUR) OR (IDHISTORIK = @IDHISTORIK AND @lidhur = 1 AND @lidhur = LIDHUR))
) SH
		
			
DECLARE @KODKONFIGAMBJENTE VARCHAR(20) = ISNULL((
SELECT	TOP 1 KODKONFIGAMBJENTE
FROM	T_KONFIGAMBJENTE 
WHERE	T_KONFIGAMBJENTE.IDKONFIGAMBJENTE = @IDKONFIGAMBJENTE),'')

			
--DECLARE @MAGAZINA VARCHAR(100) = ISNULL(( SELECT	TOP 1 CASE WHEN MAGROW = 1 THEN PERSHKRIMI ELSE '' END
--						FROM	T_NJESIADMINISTRATIVE
--								INNER JOIN (
--									SELECT IDMAGAZINA = MIN(IDMAGAZINA), MAGROW = SUM(1)
--									FROM	(
--												SELECT IDMAGAZINA FROM T_TRUPISHITJE WHERE IDSHITJEKOKA=@idfatura AND @lidhur = 0 
--												UNION  
--												SELECT IDMAGAZINA FROM T_TRUPISHITJEHISTORIK WHERE ((IDSHITJEKOKA=@idfatura AND @lidhur = 0 AND @lidhur = LIDHUR) OR (IDKOKAHISTORIK=@IDHISTORIK AND @lidhur = 1 AND @lidhur = LIDHUR))
--											) TSH
--									) SH ON T_NJESIADMINISTRATIVE.IDNJESIADM = SH.IDMAGAZINA)
--				, '')

PRINT 'MERR: Merr Variabla te pergjithshem per dokumentin: ms(' + CAST(DATEDIFF (millisecond, @EXECTIME, GETDATE()) AS VARCHAR(200)) +')'; SET @EXECTIME = GETDATE();

			
DECLARE @IDND INT = (
SELECT TOP 1 T_KONFIGAMBJENTE.IDKONFIGAMBJENTE 
FROM	T_KOKASHITJE 
INNER JOIN T_KONFIGAMBJENTE on T_KOKASHITJE.IDKONFIGAMBJENTE = T_KONFIGAMBJENTE.IDKONFIGAMBJENTE
WHERE	KODKONFIGAMBJENTE='NDF' AND T_KONFIGAMBJENTE.IDNDERMARJE = T_KOKASHITJE.IDNDERM AND T_KOKASHITJE.IDSHITJEKOKA = @idfatura AND @lidhur = 0  )
PRINT 'MERR: IDKONFIG per NDF: ms(' + CAST(DATEDIFF (millisecond, @EXECTIME, GETDATE()) AS VARCHAR(200)) +')'; SET @EXECTIME = GETDATE();
		
			
DECLARE @VLERALIDHUR FLOAT = ISNULL((
SELECT	SUM	(	
	case when sh.TOTALIMETVSHMEZBRITJE<0 
	and	(
			dk.IDKONFIGGJENERUES = @IDND 
			OR ( IDKATDOK = 1 and LLOJIVEPRIMIT in ('Arketim','Derdhje') )
			OR ( IDKATDOK = 2 and LLOJIVEPRIMIT in ('Terheqje','Pagese') )
		) THEN -1 * dl.VLERALIDHUR ELSE dl.VLERALIDHUR END
)	
FROM		T_DOKUMENTLIDHESTRUPI				dl
INNER JOIN T_DOKUMENTLIDHESKOKA		dk	ON dl.IDKOKA = dk.IDKOKA				
INNER JOIN T_KOKASHITJE				sh	ON dl.IDDOKUMENTI = sh.IDSHITJEKOKA AND dl.LLOJDOKUMENTI= sh.idnivel
INNER JOIN T_NIVELREGJISTRIMI		n	ON n.IDNIVEL = sh.IDNIVEL
LEFT OUTER JOIN T_VEPRIMBANKAKOKA	v	ON v.IDKOKA = dk.IDGJENERUES and dk.IDKONFIGGJENERUES = v.IDKONFIGAMBJENTE 
WHERE		dl.IDDOKUMENTI = @idfatura AND @lidhur = 0	AND dk.IDSTATUSDOK = 1 and dl.STATUSI=0 
), 0)
PRINT 'MERR: Vlera e lidhur per konvertimet: ms(' + CAST(DATEDIFF (millisecond, @EXECTIME, GETDATE()) AS VARCHAR(200)) +')'; SET @EXECTIME = GETDATE()
					
--CREATE TABLE #KURSETDATAFUNDIT(MONEDHAKOD VARCHAR(20) Primary key, VLERAKURSIT FLOAT)
--INSERT INTO #KURSETDATAFUNDIT
--SELECT	MONEDHAKOD, VLERAKURSIT
--FROM	(
--SELECT	T_MONEDHA.MONEDHAKOD, T_KURSET.VLERAKURSIT, ROW_NUMBER() OVER (PARTITION BY T_KURSET.IDMONEDHA ORDER BY DATAKURSIT desc, idkursi desc) AS Seq
--FROM	T_KURSET
--INNER JOIN T_MONEDHA ON T_MONEDHA.IDMONEDHA = [T_KURSET].IDMONEDHA
--WHERE	T_MONEDHA.IDSTATUSDOK <> 2 AND T_KURSET.DATAKURSIT <= @DATA  AND T_MONEDHA.IDNDERMARJE=@IDNDERMARJE
--) PARTITIONI
--WHERE	Seq = 1
--DECLARE @KURSIDATAFUNDITEUR FLOAT = ISNULL(( SELECT VLERAKURSIT FROM #KURSETDATAFUNDIT WHERE MONEDHAKOD='EUR'),1)
--DECLARE @KURSIDATAFUNDITUSD FLOAT = ISNULL(( SELECT VLERAKURSIT FROM #KURSETDATAFUNDIT WHERE MONEDHAKOD='USD'),1) 
--PRINT 'MERR: Kurset per te gjithe monedhat deri ne daten e dokumentit: ms(' + CAST(DATEDIFF (millisecond, @EXECTIME, GETDATE()) AS VARCHAR(200)) +')'; SET @EXECTIME = GETDATE()

			
--DECLARE @DOKKONVERTUAR VARCHAR(MAX) = ISNULL((
--SELECT DISTINCT	ksh.NRDOK + ' '
--FROM    (SELECT IDTRUPIKONVERTIMI FROM T_TRUPISHITJE WHERE IDSHITJEKOKA=@idfatura AND @lidhur = 0 UNION ALL SELECT IDTRUPIKONVERTIMI FROM T_TRUPISHITJEHISTORIK WHERE ((IDSHITJEKOKA=@idfatura AND @lidhur = 0 AND @lidhur = LIDHUR) OR (IDKOKAHISTORIK=@IDHISTORIK AND @lidhur = 1 AND @lidhur = LIDHUR))) AS tshk
--INNER JOIN (SELECT IDSHITJETRUPI, IDSHITJEKOKA FROM T_TRUPISHITJE UNION ALL SELECT IDSHITJETRUPI, IDSHITJEKOKA FROM T_TRUPISHITJEHISTORIK WHERE LIDHUR = 0 ) AS tsh ON tsh.IDSHITJETRUPI = tshk.IDTRUPIKONVERTIMI
--INNER JOIN (SELECT IDSHITJEKOKA, NRDOK, IDSTATUSDOK FROM T_KOKASHITJE UNION ALL SELECT IDSHITJEKOKA, NRDOK, IDSTATUSDOK FROM T_KOKASHITJEHISTORIK WHERE LIDHUR = 0 ) AS ksh ON ksh.IDSHITJEKOKA = tsh.IDSHITJEKOKA
--WHERE   IDSTATUSDOK <> 2
--FOR	XML PATH('')),'')
--PRINT 'MERR: Numri i dokumentave te konvertuara: ms(' + CAST(DATEDIFF (millisecond, @EXECTIME, GETDATE()) AS VARCHAR(200)) +')'; SET @EXECTIME = GETDATE()
					
			
DECLARE @IDKLIENTFURNITOR numeric(18,0); DECLARE @KLIENTGJENDJE FLOAT = 0; DECLARE @KLIENTGJENDJEMB FLOAT = 0; 
SELECT	@IDKLIENTFURNITOR=MAX(kf.IDKLIENTFURNITOR), @KLIENTGJENDJE = ( ISNULL(SUM(gj.VLPLUSGJENDJEKF), 0) - ISNULL(SUM(gj.VLMINUSGJENDJEKF), 0) ), @KLIENTGJENDJEMB =( ISNULL(SUM(gj.VLPLUSGJENDJEKF * gj.KURSIGJENDJEKF), 0) - ISNULL(SUM(gj.VLMINUSGJENDJEKF	* gj.KURSIGJENDJEKF), 0) )
FROM	(SELECT IDKLIENTFURNITOR FROM T_KOKASHITJE WHERE IDSHITJEKOKA=@idfatura AND @lidhur = 0 UNION ALL SELECT IDKLIENTFURNITOR FROM T_KOKASHITJEHISTORIK WHERE ((IDSHITJEKOKA=@idfatura AND @lidhur = 0 AND @lidhur = LIDHUR) OR (IDHISTORIK=@IDHISTORIK AND @lidhur = 1 AND @lidhur = LIDHUR))) AS k
INNER JOIN T_KLIENTFURNITOR AS kf ON kf.IDKLIENTFURNITOR = k.IDKLIENTFURNITOR
LEFT OUTER JOIN T_GJENDJEKF AS gj ON gj.IDKLIENTGJENDJEKF = kf.IDKLIENTFURNITOR AND gj.IDSTATUSDOK = 1
PRINT 'MERR: Gjendja e Klient/Furnitoreve: ms(' + CAST(DATEDIFF (millisecond, @EXECTIME, GETDATE()) AS VARCHAR(200)) +')'; SET @EXECTIME = GETDATE()
	
			
--DECLARE @MAGKODIGJENERUARNGASHITJA VARCHAR(20) = ISNULL((
--SELECT	njesiMagGjeneruarNgaShitja.KODI
--FROM    (SELECT IDSHITJEKOKA, IDKONFIGAMBJENTE, IDNIVEL FROM T_KOKASHITJE WHERE IDSHITJEKOKA=@idfatura AND @lidhur = 0 UNION ALL SELECT IDSHITJEKOKA, IDKONFIGAMBJENTE, IDNIVEL FROM T_KOKASHITJEHISTORIK WHERE ((IDSHITJEKOKA=@idfatura AND @lidhur = 0 AND @lidhur = LIDHUR) OR (IDHISTORIK=@IDHISTORIK AND @lidhur = 1 AND @lidhur = LIDHUR))) AS k
--INNER JOIN T_KOKAMAGAZINA			magGjeneruarNgaShitja ON magGjeneruarNgaShitja.IDGJENERUES=k.IDSHITJEKOKA AND magGjeneruarNgaShitja.IDKONFIGGJENERUES = k.IDKONFIGAMBJENTE AND magGjeneruarNgaShitja.IDNIVELGJENERUES = k.IDNIVEL 
--INNER JOIN T_NJESIADMINISTRATIVE	njesiMagGjeneruarNgaShitja ON njesiMagGjeneruarNgaShitja.IDNJESIADM = magGjeneruarNgaShitja.IDMAG),'')
--PRINT 'MERR: Magazine te ku eshte gjeneruar dokumenti i shitjes: ms(' + CAST(DATEDIFF (millisecond, @EXECTIME, GETDATE()) AS VARCHAR(200)) +')'; SET @EXECTIME = GETDATE()
		
			
CREATE TABLE #ARTIKUJ(IDARTIKULLI numeric(18,0) Primary key, BARKODI VARCHAR(100), ARKIVA VARCHAR(MAX) )
INSERT	INTO #ARTIKUJ
SELECT	IDKODI, BARKODI = ISNULL(BARKODI,''),  ARKIVAPATH = ISNULL(ARKIVAPATH,'')
FROM	(
SELECT	DISTINCT IDKODI, BARKODI=LTRIM(RTRIM(PERSHKRIMI))
FROM	(
	SELECT	rn1 = rank() over(partition by T_TRUPISHITJE.IDKODI order by T_TRUPISHITJE.IDKODI, T_KODBARI.IDKODBARI), T_TRUPISHITJE.IDKODI, T_KODBARI.PERSHKRIMI
	FROM	(SELECT *, IDHISTORIK = 0, IDKOKAHISTORIK = 0, LIDHUR = 0 FROM T_TRUPISHITJE WHERE IDSHITJEKOKA=@idfatura AND @lidhur = 0  
			 UNION ALL 
			 SELECT * FROM T_TRUPISHITJEHISTORIK WHERE ((IDSHITJEKOKA=@idfatura AND @lidhur = 0 AND @lidhur = LIDHUR) OR (IDKOKAHISTORIK=@IDHISTORIK AND @lidhur = 1 AND @lidhur = LIDHUR))  ) AS T_TRUPISHITJE
			LEFT JOIN T_KODBARI ON T_KODBARI.IDARTIKULLI = T_TRUPISHITJE.IDKODI
) Barkode				
WHERE rn1=1	
)Barkode
LEFT JOIN (
SELECT	T_ARKIVA.IDDOK, ARKIVAPATH =MAX(T_ARKIVA.PATH)
FROM	T_ARKIVA
WHERE	T_ARKIVA.IDSTATUSDOK <> 2 AND IDLLOJDOK=13
	and (
				PATH  like '%.jpg'	or PATH  like '%.jpeg'	or PATH  like '%.bmp' 
			or	PATH  like '%.dib'	or PATH  like '%.rle'	or  PATH  like '%.jpe'  
			or	PATH  like '%.jfif'	or PATH  like '%.gif'	or PATH  like '%.tif'
			or	PATH  like '%.tiff'	or PATH  like '%.png'
		)  
GROUP BY T_ARKIVA.IDDOK
) Arkiva ON Barkode.IDKODI = Arkiva.IDDOK	
PRINT 'MERR: Barkodin/Imazhin per secilin nga artikujt e shitjes: ms(' + CAST(DATEDIFF (millisecond, @EXECTIME, GETDATE()) AS VARCHAR(200)) +')'; SET @EXECTIME = GETDATE()
	
			
--DECLARE @KLIENTGJENDJEUSH FLOAT =
--ISNULL((	SELECT  SUM(ISNULL(gjendje.vlera,0))
--FROM	(	
--	SELECT	vlera=SUM(TOTALIMETVSHMEZBRITJE)
--	FROM	(SELECT IDSHITJEKOKA, IDNIVEL, IDKLIENTFURNITOR, TOTALIMETVSHMEZBRITJE, IDSTATUSDOK FROM T_KOKASHITJE 
--			UNION ALL 
--			SELECT IDSHITJEKOKA, IDNIVEL, IDKLIENTFURNITOR, TOTALIMETVSHMEZBRITJE, IDSTATUSDOK FROM T_KOKASHITJEHISTORIK WHERE LIDHUR = 0) AS T_KOKASHITJE 
--			INNER JOIN T_NIVELREGJISTRIMI ON T_NIVELREGJISTRIMI.IDNIVEL = T_KOKASHITJE.IDNIVEL
--	WHERE	IDKLIENTFURNITOR = @IDKLIENTFURNITOR  AND T_KOKASHITJE.IDSTATUSDOK <> 2 AND T_NIVELREGJISTRIMI.KODI = 'USH' AND IDSHITJEKOKA <> @idfatura AND @lidhur = 0
				
--	UNION ALL 
						
--	SELECT	vlera=-SUM(VLMINUSGJENDJEKF)
--	FROM	T_GJENDJEKF
--			INNER JOIN T_NIVELREGJISTRIMI	ON T_NIVELREGJISTRIMI.IDNIVEL = T_GJENDJEKF.IDNIVELIGJENDJEKF
--	WHERE	T_GJENDJEKF.IDKLIENTGJENDJEKF = @IDKLIENTFURNITOR AND T_GJENDJEKF.IDGJENDJEKF <> @idfatura AND @lidhur = 0 AND T_GJENDJEKF.IDSTATUSDOK = 1 AND (T_NIVELREGJISTRIMI.KODI <> 'ND' AND T_NIVELREGJISTRIMI.KODI <> 'FB')
--) AS gjendje ), 0)
--PRINT 'MERR: Gjendja e dokumentave te USH: ms(' + CAST(DATEDIFF (millisecond, @EXECTIME, GETDATE()) AS VARCHAR(200)) +')'; SET @EXECTIME = GETDATE()

			
CREATE TABLE #FATURELIKUIDUAR(MONEDHAKOD VARCHAR(20) Primary key, VLERALIKUIDUAR FLOAT)
INSERT INTO #FATURELIKUIDUAR
SELECT	MONEDHAKOD, vlera = SUM( case when [T_KOKASHITJE].TOTALIMETVSHMEZBRITJE<0 and (dk.IDKONFIGGJENERUES = @IDND  OR (IDKATDOK = 1 and LLOJIVEPRIMIT in ('Arketim','Derdhje')) OR (IDKATDOK = 2 and LLOJIVEPRIMIT in ('Terheqje','Pagese')))then -1*dl.VLERALIDHUR else dl.VLERALIDHUR end) 
FROM	T_DOKUMENTLIDHESTRUPI dl 
INNER JOIN T_KOKASHITJE					ON dl.IDDOKUMENTI = [T_KOKASHITJE].IDSHITJEKOKA 
INNER JOIN T_DOKUMENTLIDHESKOKA dk		ON dl.IDKOKA=dk.IDKOKA AND dk.IDSTATUSDOK=1 
INNER JOIN (select DISTINCT IDKOKA from T_DOKUMENTLIDHESTRUPI where IDDOKUMENTI=@idfatura AND @lidhur = 0 and STATUSI=0) Eshte ON dk.IDKOKA  = Eshte.IDKOKA
INNER JOIN T_NIVELREGJISTRIMI			ON T_NIVELREGJISTRIMI.IDNIVEL = T_KOKASHITJE.IDNIVEL
INNER JOIN T_VEPRIMBANKAKOKA			ON dl.IDDOKUMENTI = T_VEPRIMBANKAKOKA.IDKOKA AND LLOJDOKUMENTI= T_VEPRIMBANKAKOKA.IDNIVEL AND STATUSI=1
INNER JOIN T_DOKUMENTLIDHESTRUPI dl1	ON dl1.IDKOKA=dk.IDKOKA AND dk.IDSTATUSDOK=1 
INNER JOIN (SELECT *, IDHISTORIK = 0, LIDHUR = 0 FROM T_KOKASHITJE WHERE IDSHITJEKOKA=@idfatura AND @lidhur = 0 UNION ALL SELECT * FROM T_KOKASHITJEHISTORIK WHERE ((IDSHITJEKOKA=@idfatura AND @lidhur = 0 AND @lidhur = LIDHUR) OR (IDHISTORIK=@IDHISTORIK AND @lidhur = 1 AND @lidhur = LIDHUR))) AS SHITJEKOKA on dl1.IDDOKUMENTI=SHITJEKOKA.IDSHITJEKOKA and dl1.LLOJDOKUMENTI= SHITJEKOKA.IDNIVEL and dl1.STATUSI=0
INNER JOIN T_banka						ON T_VEPRIMBANKAKOKA.IDBANKA=T_banka.IDBANKA
INNER JOIN T_MONEDHA					ON T_MONEDHA.IDMONEDHA=T_BANKA.IDMONEDHABANKA 
WHERE	dk.IDSTATUSDOK<>2 and T_VEPRIMBANKAKOKA.IDSTATUSDOK=1
GROUP BY MONEDHAKOD
DECLARE @VLERALIKUIDUARLEK FLOAT=ISNULL(( SELECT VLERALIKUIDUAR FROM #FATURELIKUIDUAR WHERE MONEDHAKOD='LEK'),1)
DECLARE @VLERALIKUIDUAREUR FLOAT=ISNULL(( SELECT VLERALIKUIDUAR FROM #FATURELIKUIDUAR WHERE MONEDHAKOD='EUR'),1)
PRINT 'MERR: Vlera e Likuiduar e Fatures sipas monedhave: ms(' + CAST(DATEDIFF (millisecond, @EXECTIME, GETDATE()) AS VARCHAR(200)) +')'; SET @EXECTIME = GETDATE()


--DECLARE @IDDOKNGA numeric(18,0) = (SELECT IDDOKNGA FROM T_KOKASHITJE WHERE IDSHITJEKOKA = @idfatura)
--DECLARE @DTKRIJIMI_FILLESTARE DATETIME;
--;with Prindi as (
--   SELECT IDSHITJEKOKA,IDDOKNGA,DTKRIJIMI,IDSHITJEKOKA [RootId], IDDOKNGA [RootName],DTKRIJIMI [rootdt]
--      FROM T_KOKASHITJEHISTORIK
--	  where IDDOKNGA IS NULL and IDNDERM=@IDNDERMARJE
--	 UNION ALL
--    SELECT a.IDSHITJEKOKA,a.IDDOKNGA,a.DTKRIJIMI,b.[RootId], b.[RootName],b.[rootdt]
--      FROM T_KOKASHITJEHISTORIK a INNER JOIN Prindi b
--        ON a.IDDOKNGA = b.IDSHITJEKOKA  --  rekursioni
--) SELECT @DTKRIJIMI_FILLESTARE = DTKRIJIMI

--FROM Prindi p    where IDSHITJEKOKA=@IDDOKNGA
--option (maxrecursion 365);
--PRINT 'rekursioni: ms(' + CAST(DATEDIFF (millisecond, @EXECTIME, GETDATE()) AS VARCHAR(200)) +')'; SET @EXECTIME = GETDATE()

CREATE TABLE #T_CMIMARTIKULLI (IDARTIKULLI INT PRIMARY KEY, IDNJESIA INT, IDNJESIA2 INT, CMIMI FLOAT, CMIMI2 FLOAT)
INSERT INTO #T_CMIMARTIKULLI (IDARTIKULLI, IDNJESIA, IDNJESIA2, CMIMI, CMIMI2)
 SELECT IDARTIKULLI, IDNJESIA, IDNJESIA2, CMIMI, CMIMI2
 FROM ( SELECT IDARTIKULLI, T_CMIMARTIKULLI.IDNJESIA, T_CMIMARTIKULLI.IDNJESIA2, T_CMIMARTIKULLI.CMIMI, T_CMIMARTIKULLI.CMIMI2, ROW_NUMBER() OVER (PARTITION BY IDARTIKULLI ORDER BY IDARTIKULLI DESC) AS Seq
	    FROM T_CMIMARTIKULLI
	           LEFT OUTER JOIN T_NIVELCMIMI ON T_CMIMARTIKULLI.IDNIVELCMIMI = T_NIVELCMIMI.IDNIVELCMIMI         
	    WHERE NIVELCMIMIBAZE = 1 AND LLOJINIVELCMIMI = 0 AND T_CMIMARTIKULLI.IDSTATUSDOK <> 2 AND T_CMIMARTIKULLI.IDNDERMARJE = @IDNDERMARJE
	  ) PARTITIONI
 WHERE Seq = 1				
			
IF EXISTS ( SELECT 1 FROM (SELECT FATUREPERMBLEDHESE FROM T_KOKASHITJE WHERE IDSHITJEKOKA=@idfatura AND @lidhur = 0 UNION ALL SELECT FATUREPERMBLEDHESE FROM T_KOKASHITJEHISTORIK WHERE ((IDSHITJEKOKA=@idfatura AND @lidhur = 0 AND @lidhur = LIDHUR) OR (IDHISTORIK=@IDHISTORIK AND @lidhur = 1 AND @lidhur = LIDHUR))) AS SHITJEKOKA WHERE FATUREPERMBLEDHESE = 1)
BEGIN					
SELECT  -- Koka e Dokumentit te Shitjes	
URL=REPLACE(CONCAT('https://efiskalizimi-app.tatime.gov.al/invoice-check/#/verify?','iic=',IIC,'&','tin=',nd.NDERMARJENIPT,'&','crtd=', CASE WHEN ((SELECT FORMAT(SYSDATETIMEOFFSET(), 'zzz')) = '+00:00') then  CONVERT(VARCHAR(50), TODATETIMEOFFSET (CONVERT(DATETIMEOFFSET(0),CAST((SELECT CONVERT(VARCHAR(10), K.DTFATURE, 111)) + ' ' +CONVERT(VARCHAR(10),(SELECT CONVERT(TIME,CONVERT(VARCHAR(50), TODATETIMEOFFSET(k.DTKRIJIMIPAJISJE,(SELECT FORMAT(SYSDATETIMEOFFSET(), 'zzz')))AT TIME ZONE 'UTC' ,126)))) AS datetimeoffset) , 126),(SELECT FORMAT(SYSDATETIMEOFFSET(), 'zzz')))  AT TIME ZONE 'UTC', 126)
ELSE CONVERT(VARCHAR(50), TODATETIMEOFFSET (CONVERT(DATETIMEOFFSET(0),CAST((SELECT CONVERT(VARCHAR(10), K.DTFATURE, 111)) + ' ' +CONVERT(VARCHAR(10),(SELECT CONVERT(TIME,CONVERT(VARCHAR(50), TODATETIMEOFFSET(k.DTKRIJIMIPAJISJE,(SELECT FORMAT(SYSDATETIMEOFFSET(), 'zzz'))) ,126)))) AS datetimeoffset) , 126),(SELECT FORMAT(SYSDATETIMEOFFSET(), 'zzz')))  AT TIME ZONE 'Central European Standard Time', 126) END
,'&','prc=') + STR((TOTALIMETVSHMEZBRITJE)*KURSI,LEN((TOTALI-k.ZBRITJE)*KURSI) + 3,2),' ',''),
LLOGARITEBANKARE = (STUFF(
                        (   
						SELECT  CONVERT(NVARCHAR(20), ' '+ EMERBANKA + '  ' + NRLLOGARIBANKA) + '                                                                      '
                            FROM T_BANKA 
                            WHERE SHFAQNEEINVOICE = 1 AND LLOJARKABANKA = 1
                            FOR xml path('')
                        )
                        , 1
                        , 1
                        , '')),
NRDOK = k.NRDOK, m.MONEDHAKOD, NRSERIAL = k.NRSERIAL,  SHENIME2 = k.SHENIME2 , DTDOK = k.DTDOK, DTKRIJIMI = k.DTKRIJIMI,DTFATURE = k.DTFATURE,DTKRIJIMIPAJISJE = k.DTKRIJIMIPAJISJE, k.TOTALIMETVSHMEZBRITJE, PERQINDJEZBRITJE = k.PERQINDJEZBRITJE, ZBRITJE = k.ZBRITJE, TOTALI = ROUND(k.TOTALI,2), TVSHTOTAL = k.TVSH,KURSI = k.KURSI, k.NRPROJEKT, k.IDMENYREPAGESE, PershkrimiKokaShitje = k.PERSHKRIMI	
, nv.IDKATDOK, KODI1 = nv.KODI, PERSHKRIMNIVELI = nv.PERSHKRIMI, KODKONFIGAMBJENTE=@KODKONFIGAMBJENTE, kfl.NRREFERENCEKOKAFLETEKONTABEL, KODIGRUP2 = T_GRUPIMDOKUMENTIKOKA.KODI, kodGrupDok1 = grupDok1.KODI,k.KERKUARNGA,k.IIC,k.NIVF,k.EIC,TipiEinvoice = (SELECT KODI+PERSHKRIMI FROM T_TIPIEINVOICE WHERE ID = k.eInvoiceType),Procesi = (SELECT KODI+PERSHKRIMI FROM T_PROCESI WHERE ID = k.Procesi),MENYREPAGESE = (CASE WHEN k.IDMENYREPAGESE = 0 then 'Me mirebesim' WHEN k.IDMENYREPAGESE = 4 then 'Pagese' WHEN k.IDMENYREPAGESE = 5 then 'Pagese Automatike' WHEN k.IDMENYREPAGESE = 6 then 'Cash 1 Bank' WHEN k.IDMENYREPAGESE = 7 then 'Me parapagim' WHEN k.IDMENYREPAGESE = 8 then 'Arke' WHEN k.IDMENYREPAGESE = 9 then 'Karte krediti' WHEN k.IDMENYREPAGESE = 10 then 'Pezull' WHEN k.IDMENYREPAGESE = 11 then 'Banke' END),StatusiFiskalizuar = (case when k.NIVF = '' then 'Jo fiskalizuar' ELSE 'Fiskalizuar' END),TotaliPaTvsh = (k.Totali - k.TVSH),CASE WHEN IDMENYREPAGESE=5 THEN 'Faturë me para në dorë' ELSE 'Noncash' END as MENYREPAGESE					
-- Klienti
, k.AFATIKOHOR, DATEMATURIMI = k.DTMATURIMI, diteMaturimi = CASE WHEN isnull(k.DTMATURIMI,0)=0 THEN 0 ELSE DATEDIFF(DAY,k.DTDOK,k.DTMATURIMI) END
, KODIKF = kf.KODKLIENTFURNITOR, kf.EMERTIMIKF, EMERKERKRIMIKF = kf.EMERKERKRIMIKF, kf.NIPTKF, LICENCAKF = kf.LICENCA, NRTVSHKF = kf.NRTVSH, kf.LLOGARIBANKAREKF, kf.CELKF, kf.TELKF, kf.FAXKF, kf.EMAILKF, T_QYTETI.QYTETIEMRI, kf.SHTETIKF, kf.DATELINDJAKF, kodpostar = T_QYTETI.QYTETIEMRI+' '+a.KODIPOSTAR, ADRESA = ISNULL(a.ADRESA,''), adresakf = a.ADRESA	
, grkf.PERSHKRIMGRUPI, monedha_kf = T_MONEDHA.MONEDHAKOD, detyrimi = @KLIENTGJENDJE, detyrimi_mb = @KLIENTGJENDJEMB, WEBPAGEKF = kf.WEBPAGEKF, AKTIVITETIKF = kf.AKTIVITETIKF ,mat.PERSHKRIMMATURIMI
							
-- Transporti
, k.ADRESAFATURIMIT, k.ADRESADERGIMIT, k.EMERKLIENTI, KONTAKTI = k.KONTAKTI, k.MARRESI, k.NIPTK, DTTRANSPORTIMI = k.DTTRANSPORTIMI, transportuesi = T_TRANSPORTUES.EMERTIMI, transp_adresa = T_TRANSPORTUES.ADRESA, transp_tel = T_TRANSPORTUES.TEL, transp_nipt = T_TRANSPORTUES.NIPT, transp_Targa = T_TRANSPORTUES.TARGA
, KILOMETRAAUTO = k.KILOMETRAAUTO, TARGAKSH = k.TARGA, SHOFERIKSH = K.SHOFERI, T_AUTOMJETE.TARGA, T_AUTOMJETE.MARKA, T_AUTOMJETE.KILOMETRA, PERSHKRIMMODELI = T_MODELAUTOMJETI.PERSHKRIMMODELI, MENYRELIFERIMI = mentr.PERSHKRIMIMENYRETRANSPORTI ,T_OPERATORE.KODI as KODIOPERATORIT
						
-- Trupi i Dokumentit te Shitjes 
, MAX(t.IDSHITJETRUPI) IDSHITJETRUPI, t.IDLLOJVEPRIMI, t.KODI, t.PERSHKRIMI, SASIA=SUM(t.SASIA), t.CMIMI, VLEFTAPATVSH = SUM(t.VLEFTAPATVSH), VLEFTAMETVSH = SUM(t.VLEFTAMETVSH), TVSHKODI = T_TAKSAT.KODI, Tvsh1 = T_TAKSAT.NORMAPERQINDJE, NivelTvshTrupi = ISNULL(T_TAKSAT.NORMAPERQINDJE,0)*0.01, tvsh = ISNULL((T_TAKSAT.NORMAPERQINDJE/100),0), cmimiMeTvsh = (t.CMIMI*(1+ISNULL(T_TAKSAT.NORMAPERQINDJE,0)*0.01))
, CMIMIPATVSHMEZBRITJE = (t.CMIMI*(1-t.ZBRITJE/100)), VLEFTAPAZBRITJE = SUM(t.SASIA * t.CMIMI), t.LLOJZBRITJE, ZBRITJEPERQ = case  when  ( SUM(t.SASIA) * t.CMIMI )=0 then 0 else   ( (SUM(t.SASIA*t.CMIMI*t.ZBRITJE)/( SUM(t.SASIA) * t.CMIMI )) ) end, t.ZBRITJEVLERE, ZBRITJETRUPIPERSKONTO = CASE WHEN (1-t.ZBRITJE/100)<>0 THEN (t.VLEFTAMETVSH*t.ZBRITJE/100)/(1-t.ZBRITJE/100) ELSE t.ZBRITJEVLERE END
, PERSHKRIMNJESIA = n.KODNJESIA, t.GJERESI, t.GJATESI, t.SASIPERMASE, PERSHK_SHENIME = t.PERSHKRIMI+' '+t.SHENIME
, t.SHENIME
, TRUPSHENIME = t.SHENIME, TRUPSHENIME2 = t.SHENIME2
, llog.EMERLLOGARI_sq As EMERLLOGARI_1, llog.EMERLLOGARI_en As EMERLLOGARI_2, llogB.LLOGSHENIME5, t.DTMBARIMI

-- Artikujt e trupit te dokumentit
, t.IDKODI AS IDARTIKULLI, lloji = ISNULL(art.LLOJIART,1), art.KODARTIKULLI, art.PERSHKRIMARTIKULLI, art.PERSHKRIMIANGARTIKULLI, art.KODIDOGANORARTIKULLI, art.ORIGJINEARTIKULLI, art.PERSHKRIMTEFURNITORI, art.GARANCIA AS AfatGarancie, art.VENDODHJEARTIKULLI ,art.PESHABRUTOARTIKULLI, art.PESHANETOARTIKULLI
,art.MINIMUMARTIKULLI, art.MARKA AS MARKE, art.SHASIA
, TVSHARTIKULLI = artTakse.NORMAPERQINDJE, NJESI1 = nj1.PERSHKRIMNJESIA, NJESI2 = nj2.PERSHKRIMNJESIA, koeficienti = art.KOEFICENTARTIKULLI, koeficenti = CASE WHEN art.NJESI1ARTIKULLI = t.IDNJESIA THEN 1 ELSE art.KOEFICENTARTIKULLI END	
, serialart = d1.KODDETAJIMARTIKULLI
, detajim1 = ISNULL(d1.KODDETAJIMARTIKULLI, ''), detajim2 = ISNULL(d2.KODDETAJIMARTIKULLI, ''), T_KODIFIKIMARTIKULLI.KODKODIFIKIMI, T_KODIFIKIMARTIKULLI.PERSHKRIMKODIFIKIMI, KODKODIFIKIMI2 = kodifikim2.KODKODIFIKIMI, kodbari = kodbarArkiv.BARKODI, arkiva_path = kodbarArkiv.ARKIVA, LlojGarancie = T_GARANCIA.KODGARANCIA, artFurnitoriKryesor = artFurnitor.EMERTIMIKF 
						
-- Agjentet e shitjeve
, agj.EMRIAGJENTSHITJE, agj.MBIEMRIAGJENTSHITJE, EmerMbiemer = agj.EMRIAGJENTSHITJE+' '+agj.MBIEMRIAGJENTSHITJE, agj.TELAGJENTSHITJE, EmerMbiemer2 = agj2.EMRIAGJENTSHITJE+' '+agj2.MBIEMRIAGJENTSHITJE, EmerMbiemer3 = agj3.EMRIAGJENTSHITJE+' '+agj3.MBIEMRIAGJENTSHITJE  	
						
-- Dege/NjesiAdministrative/Pike Shitje Furnizimi
, PershkrimNjesiAdm = T_DEGEADMINISTRATIVE.PERSHKRIMI,kodBiznesi = T_DEGEADMINISTRATIVE.KODNJESIEBIZNES, kodmagazina = T_NJESIADMINISTRATIVE.KODI, T_NJESIADMINISTRATIVE.ADRESA as Adresadok,pershkrimMagazina = njesi.PERSHKRIMI, adresaMagazina = njesi.ADRESA,telMagazina = njesi.TELEFON, emailMagazina = njesi.EMAIL, PIKESHITJE = pk.KODI, PIKESHITJEPERSHKRIMI = pk.PERSHKRIMI, ADRESAPIKESHITJEFURNIZIMI = pk.ADRESA
						
-- Userat
, PERDORUESI = k.IDPERDORUESI, perd.PERDORUESUSERNAME, EmerMbiemerPerdorues = perd.PERDORUESEMRI + ' ' + perd.PERDORUESMBIEMRI, idkrijuesi= k.IDKRIJUESI, Krijuesi = krijues.PERDORUESEMRI, MbiemerKrij = krijues.PERDORUESMBIEMRI, krijues.PERDORUESADRESA, krijues.PERDORUESFAX, PERDORUESTEL = krijues.PERDORUESTEL, PERDORUESEMAIL = krijues.PERDORUESEMAIL
						
-- Ndermarrja
, KODINDERMARJE = nd.NDERMARJEKODI, nd.NDERMARJEPERSHK, MONEDHANDERMARJE = m2.MONEDHAKOD, nd.NDERMARJEKODIFISK
, nd.NDERMARJENIPT
, NIPTnd = nd.NDERMARJENIPT, NDERMARJETVSH = nd.NRTVSH, NDERMARJELICENC = nd.NDERMARJELICEN, nd.NDERMARJETEL, nd.NDERMARJEFAX, nd.NDERMARJEMAIL, nd.NDERMARJEVEND, NdermQyteti = qyteti.QYTETIEMRI,
								
-- Specifike per kliente, duhet te gjenden se kush i perdor qe te mos llogariten per te gjithe
  CMIMIPATVSH = CASE WHEN isnull(nvc.BRUTONETONIVELCMIMI, 0) = 0 THEN t.cmimi WHEN (isnull(nvc.BRUTONETONIVELCMIMI, 0) = 1 ) THEN (t.CMIMI / (1 + (isNull(artTakse.NORMAPERQINDJE, 0) * 0.01))) END,
  VleraMbetur = CASE WHEN k.TOTALIMETVSHMEZBRITJE > 0 THEN ROUND(k.TOTALIMETVSHMEZBRITJE - @VLERALIDHUR, 2) ELSE ROUND(k.TOTALIMETVSHMEZBRITJE + @VLERALIDHUR, 2) END,
  StatusVleraMbetur = CASE WHEN ROUND(@VLERALIDHUR, 2) = 0 THEN 'E Hapur' WHEN ROUND(k.TOTALIMETVSHMEZBRITJE - @VLERALIDHUR, 2) > 0 THEN 'E Pjesshme' WHEN ROUND(k.TOTALIMETVSHMEZBRITJE - @VLERALIDHUR, 2) = 0 THEN 'E Mbyllur' ELSE 'E Tejkaluar' END

-- magazina = @MAGKODIGJENERUARNGASHITJA, MagPershkTeke = @MAGAZINA, TOPMAGPERSHKRIM = COALESCE(njesi.PERSHKRIMI, T_NJESIADMINISTRATIVE.PERSHKRIMI, '')	,					
-- CMIMBAZEBlerje = CASE WHEN T_CMIMARTIKULLI.IDNJESIA=n.IDNJESIA THEN CASE ISNULL([T_CMIMARTIKULLI].CMIMI,'') WHEN 0 THEN '' ELSE CONVERT(VARCHAR, [T_CMIMARTIKULLI].CMIMI) END WHEN T_CMIMARTIKULLI.IDNJESIA2=n.IDNJESIA THEN CASE ISNULL(cmimi2, 0) WHEN 0 THEN '' ELSE CONVERT(VARCHAR, CMIMI2) END ELSE '' END 
--, BRUTONETONIVELCMIMI = ISNULL(nvC.BRUTONETONIVELCMIMI, 0), 					
--, NrDokKonv = @DOKKONVERTUAR,case  isnull(@DOKKONVERTUAR,'') when ''  then '' else @DOKKONVERTUAR + '/' end as NrDokKonvRec  ,NRDOKREFERUAR = konvkoka.NRDOK, klientiNgaShitjeKonv = T_KLIENTFURNITOR.EMERTIMIKF, DETYRIMIUSHARK = @KLIENTGJENDJEUSH, 
--, KURSIIDTDOKFATURE = @KURSIDATAFUNDITEUR, KURSIIDTDOKFATURE2 = @KURSIDATAFUNDITUSD, vleraLek = @VLERALIKUIDUARLEK, vleraEur = @VLERALIKUIDUAREUR
--, GJENDJA ='', DIFERENCA='', ARTNJESIA=''						 
--, DATEAKTIVIZIMI=NULL, SFDL=NULL, CILDL=NULL, AXDL=NULL, SFDA=NULL, CILDA=NULL, AXDA=NULL, SFML=NULL, CILML=NULL, AXML=NULL, SFMA=NULL, CILMA=NULL, AXMA=NULL, DIST_INTERPUPILARE=NULL
--, SASIAM3 = 0, GJENDJAMQ = 0, GJENDJAMK = 0 ,  isnull( @DTKRIJIMI_FILLESTARE,k.DTKRIJIMI) as DTKRIJIMIFILLESTARE,isnull(T_KODBARI.PERSHKRIMI ,'')as BARKODDOK

FROM    ( SELECT NRDOK, NRSERIAL, SHENIME2, DTDOK, DTKRIJIMI,DTFATURE,DTKRIJIMIPAJISJE, TOTALIMETVSHMEZBRITJE, PERQINDJEZBRITJE, ZBRITJE, TOTALI, TVSH, KURSI, NRPROJEKT, IDMENYREPAGESE, PERSHKRIMI, KERKUARNGA, AFATIKOHOR, DTMATURIMI, KILOMETRAAUTO, 
                 TARGA, SHOFERI, ADRESAFATURIMIT, ADRESADERGIMIT, EMERKLIENTI, KONTAKTI, MARRESI, NIPTK, DTTRANSPORTIMI, IDPERDORUESI, IDKRIJUESI, IDDEGEADMINISTRATIVE, IDAUTOMJETI, IDSHITJEKOKA, IDKONFIGAMBJENTE, IDMONEDHA,
		         IDPIKESHITJEFURNIZIMI, IDMENYRETRANSPORT, IDTRANSPORTUES, IDNDERM, IDKLIENTFURNITOR, IDNIVEL, IDAGJENT, IDAGJENTI2, IDAGJENTI3, IDGRUP1, IDGRUP2, IDHISTORIK = 0, LIDHUR = 0 ,IIC,NIVF,idarka,IDOPERATOR,EIC,Procesi,eInvoiceType
          FROM T_KOKASHITJE 
          WHERE IDSHITJEKOKA=@idfatura AND @lidhur = 0 
          UNION ALL 
          SELECT NRDOK, NRSERIAL, SHENIME2, DTDOK, DTKRIJIMI,DTFATURE,DTKRIJIMIPAJISJE, TOTALIMETVSHMEZBRITJE, PERQINDJEZBRITJE, ZBRITJE, TOTALI, TVSH, KURSI, NRPROJEKT, IDMENYREPAGESE, PERSHKRIMI, KERKUARNGA, AFATIKOHOR, DTMATURIMI, KILOMETRAAUTO, 
                 TARGA, SHOFERI, ADRESAFATURIMIT, ADRESADERGIMIT, EMERKLIENTI, KONTAKTI, MARRESI, NIPTK, DTTRANSPORTIMI, IDPERDORUESI, IDKRIJUESI, IDDEGEADMINISTRATIVE, IDAUTOMJETI, IDSHITJEKOKA, IDKONFIGAMBJENTE, IDMONEDHA,
		         IDPIKESHITJEFURNIZIMI, IDMENYRETRANSPORT, IDTRANSPORTUES, IDNDERM, IDKLIENTFURNITOR, IDNIVEL, IDAGJENT, IDAGJENTI2, IDAGJENTI3, IDGRUP1, IDGRUP2, IDHISTORIK, LIDHUR  ,iic,NIVF,idarka,IDOPERATOR,EIC,Procesi,eInvoiceType
          FROM T_KOKASHITJEHISTORIK 
          WHERE ((IDSHITJEKOKA = @idfatura AND @lidhur = 0 AND @lidhur = LIDHUR) OR (IDHISTORIK = @IDHISTORIK AND @lidhur = 1 AND @lidhur = LIDHUR))
		) AS k
LEFT OUTER JOIN T_DEGEADMINISTRATIVE ON T_DEGEADMINISTRATIVE.IDDEGEADMINISTRATIVE = k.IDDEGEADMINISTRATIVE
LEFT OUTER JOIN T_AUTOMJETE ON T_AUTOMJETE.IDAUTOMJETI = k.IDAUTOMJETI
LEFT OUTER JOIN T_MODELAUTOMJETI ON T_MODELAUTOMJETI.IDMODELI = T_AUTOMJETE.MODELAUTOMJETI
LEFT OUTER JOIN T_KOKAFLETEKONTABEL kfl ON kfl.IDGJENERUES = k.IDSHITJEKOKA AND kfl.IDKONFIGGJENERUES = k.IDKONFIGAMBJENTE
LEFT OUTER JOIN T_MONEDHA AS m ON m.IDMONEDHA = k.IDMONEDHA
LEFT OUTER JOIN T_PIKESHITJEFURNIZIMI pk ON k.IDPIKESHITJEFURNIZIMI = pk.IDPIKESHITJEFURNIZIMI
LEFT OUTER JOIN T_MENYRATRANSPORTI AS mentr ON k.IDMENYRETRANSPORT = mentr.IDMENYRETRANSPORTI
LEFT OUTER JOIN T_TRANSPORTUES ON k.IDTRANSPORTUES = T_TRANSPORTUES.IDTRANSPORTUES
LEFT OUTER JOIN ( SELECT IDSHITJEKOKA, IDSHITJETRUPI, KODI, IDKODI, IDLLOJVEPRIMI, PERSHKRIMI, SASIA, CMIMI, TVSH, VLEFTAPATVSH, VLEFTAMETVSH, ZBRITJE, LLOJZBRITJE, ZBRITJEVLERE, GJERESI, GJATESI,
                         SASIPERMASE, SHENIME, SHENIME2, DTMBARIMI, IDNJESIA, IDTRUPIKONVERTIMI, IDTRUPIKONVERTIMBLERJE, IDBARKODI, IDMAGAZINA, IDDETAJIMART, IDDETAJIMART2, IDHISTORIK = 0, IDKOKAHISTORIK = 0, LIDHUR = 0 
                  FROM T_TRUPISHITJE 
                  WHERE IDSHITJEKOKA = @idfatura 
                  UNION ALL 
                  SELECT IDSHITJEKOKA, IDSHITJETRUPI, KODI, IDKODI, IDLLOJVEPRIMI, PERSHKRIMI, SASIA, CMIMI, TVSH, VLEFTAPATVSH, VLEFTAMETVSH, ZBRITJE, LLOJZBRITJE, ZBRITJEVLERE, GJERESI, GJATESI,
                         SASIPERMASE, SHENIME, SHENIME2, DTMBARIMI, IDNJESIA, IDTRUPIKONVERTIMI, IDTRUPIKONVERTIMBLERJE, IDBARKODI, IDMAGAZINA, IDDETAJIMART, IDDETAJIMART2, IDHISTORIK, IDKOKAHISTORIK, LIDHUR
                  FROM T_TRUPISHITJEHISTORIK 
                  WHERE LIDHUR = 0 AND IDSHITJEKOKA = @idfatura
                ) AS t ON t.IDSHITJEKOKA = k.IDSHITJEKOKA
LEFT OUTER JOIN ( SELECT IDSHITJEKOKA, IDSHITJETRUPI, IDHISTORIK = 0, IDKOKAHISTORIK = 0, LIDHUR = 0 
				  FROM T_TRUPISHITJE
                  WHERE IDSHITJEKOKA = @idfatura 
                  UNION ALL 
                  SELECT IDSHITJEKOKA, IDSHITJETRUPI, IDHISTORIK, IDKOKAHISTORIK, LIDHUR 
                  FROM T_TRUPISHITJEHISTORIK 
                  WHERE LIDHUR = 0 AND IDSHITJEKOKA = @idfatura
                ) konvtrupi ON konvtrupi.IDSHITJETRUPI = t.IDTRUPIKONVERTIMI
LEFT OUTER JOIN ( SELECT IDSHITJEKOKA, NRDOK, IDHISTORIk = 0, LIDHUR = 0 
                  FROM T_KOKASHITJE 
                  WHERE IDSHITJEKOKA = @idfatura AND @lidhur = 0 
                  UNION ALL 
                  SELECT IDSHITJEKOKA, NRDOK, IDHISTORIK, LIDHUR 
                  FROM T_KOKASHITJEHISTORIK 
                  WHERE ((IDSHITJEKOKA = @idfatura AND @lidhur = 0 AND @lidhur = LIDHUR) OR (IDHISTORIK = @IDHISTORIK AND @lidhur = 1 AND @lidhur = LIDHUR))
                ) konvkoka ON konvkoka.IDSHITJEKOKA = konvtrupi.IDSHITJEKOKA
LEFT OUTER JOIN ( SELECT IDSHITJEKOKA, IDSHITJETRUPI, IDHISTORIK = 0, IDKOKAHISTORIK = 0, LIDHUR = 0 
                  FROM T_TRUPISHITJE 
                  WHERE IDSHITJEKOKA = @idfatura AND @lidhur = 0
                  UNION ALL 
                  SELECT IDSHITJEKOKA, IDSHITJETRUPI, IDHISTORIK, IDKOKAHISTORIK, LIDHUR   
                  FROM T_TRUPISHITJEHISTORIK 
                  WHERE ((IDSHITJEKOKA = @idfatura AND @lidhur = 0 AND @lidhur = LIDHUR) OR (IDKOKAHISTORIK = @IDHISTORIK AND @lidhur = 1 AND @lidhur = LIDHUR))
                ) AS SHITJETRUPI ON t.IDTRUPIKONVERTIMBLERJE = SHITJETRUPI.IDSHITJETRUPI
LEFT OUTER JOIN ( SELECT IDSHITJEKOKA, IDKLIENTFURNITOR, IDHISTORIk = 0, LIDHUR = 0 
                  FROM T_KOKASHITJE 
                  WHERE IDSHITJEKOKA = @idfatura AND @lidhur = 0 
                  UNION ALL 
                  SELECT IDSHITJEKOKA, IDKLIENTFURNITOR, IDHISTORIK, LIDHUR  
                  FROM T_KOKASHITJEHISTORIK 
                  WHERE ((IDSHITJEKOKA = @idfatura AND @lidhur = 0 AND @lidhur = LIDHUR) OR (IDHISTORIK = @IDHISTORIK AND @lidhur = 1 AND @lidhur = LIDHUR))
                ) konvertuarNgaKokaSh ON SHITJETRUPI.IDSHITJEKOKA = konvertuarNgaKokaSh.IDSHITJEKOKA
LEFT OUTER JOIN T_KODBARI ON T_KODBARI.IDKODBARI = t.IDBARKODI
LEFT OUTER JOIN T_KLIENTFURNITOR ON T_KLIENTFURNITOR.IDKLIENTFURNITOR = konvertuarNgaKokaSh.IDKLIENTFURNITOR
LEFT OUTER JOIN T_NJESIADMINISTRATIVE ON T_NJESIADMINISTRATIVE.IDNJESIADM = t.IDMAGAZINA
LEFT OUTER JOIN T_KOKAMAGAZINA tk ON tk.IDGJENERUES = k.IDSHITJEKOKA AND tk.IDKONFIGGJENERUES = k.IDKONFIGAMBJENTE
LEFT OUTER JOIN T_NJESIADMINISTRATIVE njesi ON njesi.IDNJESIADM = tk.IDMAG
LEFT OUTER JOIN T_NJESIARTIKULLI AS n ON n.IDNJESIA = t.IDNJESIA
LEFT OUTER JOIN T_NDERMARJE AS nd ON nd.IDNDERMARJE = k.IDNDERM
LEFT OUTER JOIN T_KLIENTFURNITOR AS kf ON kf.IDKLIENTFURNITOR = k.IDKLIENTFURNITOR
LEFT OUTER JOIN T_LLOGARI ON kf.IDLLOGARI = T_LLOGARI.IDLLOGARI
LEFT OUTER JOIN T_MONEDHA ON T_LLOGARI.MONEDHA = T_MONEDHA.IDMONEDHA
LEFT OUTER JOIN T_QYTETI qyteti on qyteti.IDQYTETI= nd.NDERMARJAQYTETI
LEFT OUTER JOIN T_QYTETI ON T_QYTETI.IDQYTETI = kf.QYTETIKF
LEFT OUTER JOIN T_NIVELREGJISTRIMI ON T_NIVELREGJISTRIMI.IDNIVEL = k.IDNIVEL
LEFT OUTER JOIN T_ADRESAKLIENTFURNITOR AS a ON a.IDKLIENTFURNITOR = kf.IDKLIENTFURNITOR AND a.IDTIPADRESE = 1
LEFT OUTER JOIN T_NIVELREGJISTRIMI AS nv ON nv.IDNIVEL = k.IDNIVEL
LEFT OUTER JOIN T_PERDORUESI AS perd ON k.IDPERDORUESI = perd.IDPERDORUES
LEFT OUTER JOIN T_PERDORUESI AS krijues ON k.IDKRIJUESI = krijues.IDPERDORUES
LEFT OUTER JOIN T_MONEDHA m2 ON m2.IDMONEDHA = nd.NDERMARJEMON
LEFT OUTER JOIN T_TAKSAT ON t.TVSH = T_TAKSAT.IDTAKSA
LEFT OUTER JOIN T_NIVELCMIMI AS nvC ON nvC.IDNIVELCMIMI = kf.IDNIVELCMIMI
LEFT OUTER JOIN T_ARTIKULLI art ON t.IDKODI = art.IDARTIKULLI							
LEFT OUTER JOIN #ARTIKUJ kodbarArkiv ON t.IDKODI = kodbarArkiv.IDARTIKULLI
LEFT OUTER JOIN T_NJESIARTIKULLI nj1  ON art.NJESI1ARTIKULLI = nj1.IDNJESIA
LEFT OUTER JOIN T_NJESIARTIKULLI nj2 ON art.NJESI2ARTIKULLI = nj2.IDNJESIA
LEFT OUTER JOIN T_TAKSAT artTakse on artTakse.IDTAKSA = art.IDTVSH
LEFT OUTER JOIN T_KLIENTFURNITOR artFurnitor ON artFurnitor.IDKLIENTFURNITOR = art.IDFURNITORIKRYESOR
LEFT OUTER JOIN T_KODIFIKIMARTIKULLI ON art.KODIFIKIMI1ARTIKULLI = T_KODIFIKIMARTIKULLI.IDKODIFIKIMI
LEFT OUTER JOIN T_KODIFIKIMARTIKULLI as kodifikim2 ON art.KODIFIKIMI2ARTIKULLI = kodifikim2.IDKODIFIKIMI 
LEFT OUTER JOIN T_LLOGARI llog ON t.IDKODI = llog.IDLLOGARI
LEFT OUTER JOIN T_DETAJIMARTIKULLI d1 ON t.IDDETAJIMART = d1.IDDETAJIMARTIKULLI
LEFT OUTER JOIN T_DETAJIMARTIKULLI d2 ON t.IDDETAJIMART2 = d2.IDDETAJIMARTIKULLI
LEFT OUTER JOIN T_GARANCIA ON art.IDLLOJGARANCIA = T_GARANCIA.IDLLOJGARANCIA
LEFT OUTER JOIN T_GRUPEKF grkf ON kf.GRUPIM1KF = grkf.IDGRUPI
LEFT OUTER JOIN T_AGJENTSHITJE agj ON k.IDAGJENT = agj.IDAGJENTSHITJE
LEFT OUTER JOIN T_AGJENTSHITJE agj2 ON k.IDAGJENTI2 = agj2.IDAGJENTSHITJE
LEFT OUTER JOIN T_AGJENTSHITJE agj3 ON k.IDAGJENTI3 = agj3.IDAGJENTSHITJE
LEFT OUTER JOIN T_GRUPIMDOKUMENTIKOKA ON T_GRUPIMDOKUMENTIKOKA.IDGRUPIMKOKA = K.IDGRUP2
LEFT OUTER JOIN T_GRUPIMDOKUMENTIKOKA grupDok1 ON grupDok1.IDGRUPIMKOKA = K.IDGRUP1
LEFT OUTER JOIN T_NDERMARJE on k.IDNDERM=T_NDERMARJE.IDNDERMARJE
LEFT OUTER JOIN T_TAKSAT tvshNdermarrje ON tvshNdermarrje.IDTAKSA = T_NDERMARJE.NIVELTVSH
LEFT OUTER JOIN T_LLOGARI llogB ON llogB.IDLLOGARI = art.IDLLOGARIBLERJE
LEFT OUTER JOIN T_MATURIMI mat ON kf.MATURIMIKF = mat.IDMATURIMI
LEFT OUTER JOIN #T_CMIMARTIKULLI ON #T_CMIMARTIKULLI.IDARTIKULLI = art.IDARTIKULLI
LEFT JOIN T_banka ON t_banka.idbanka=k.idarka
LEFT OUTER JOIN t_operatore   ON K.IDOPERATOR=t_operatore.IDOPERATOR
				 
GROUP BY T_DEGEADMINISTRATIVE.PERSHKRIMI, k.IDSHITJEKOKA, k.NRDOK, k.KILOMETRAAUTO, k.KONTAKTI, k.DTDOK, k.DTTRANSPORTIMI, k.DTKRIJIMI, k.DTMATURIMI, k.NRSERIAL, k.SHENIME2, k.TOTALI, k.ZBRITJE, k.TVSH, k.KURSI,
         k.IDPERDORUESI, k.IDKRIJUESI, k.IDNIVEL, k.PERSHKRIMI, k.IDMENYREPAGESE, k.ADRESAFATURIMIT, k.ADRESADERGIMIT, k.TOTALIMETVSHMEZBRITJE, k.NIPTK, k.MARRESI, k.AFATIKOHOR, art.PERSHKRIMIANGARTIKULLI, 
		 art.PERSHKRIMARTIKULLI, art.PERSHKRIMTEFURNITORI, art.NJESI1ARTIKULLI, art.KOEFICENTARTIKULLI, art.IDARTIKULLI, art.GARANCIA, art.VENDODHJEARTIKULLI, art.PESHABRUTOARTIKULLI, art.PESHANETOARTIKULLI, 
		 art.MINIMUMARTIKULLI, t.VLEFTAMETVSH, t.ZBRITJE, t.IDLLOJVEPRIMI, t.KODI, t.PERSHKRIMI, t.IDNJESIA, t.CMIMI, t.GJERESI, t.GJATESI, t.SASIPERMASE, nd.NDERMARJEKODIFISK, llog.EMERLLOGARI_sq, llog.EMERLLOGARI_en,
         nd.NDERMARJEPERSHK, nd.NDERMARJENIPT, nd.NDERMARJEVEND, nd.NDERMARJETEL, nd.NDERMARJEFAX, nd.NDERMARJEVEND, nd.NDERMARJEMAIL, nd.NDERMARJEKODI, nd.NDERMARJENIPT, nd.NRTVSH, nd.NDERMARJELICEN, kf.EMERTIMIKF,
		 kf.NIPTKF, kf.TELKF, kf.FAXKF, kf.LLOGARIBANKAREKF, kf.KODKLIENTFURNITOR, kf.EMAILKF, kf.SHTETIKF, kf.LICENCA, kf.NRTVSH, kf.EMERKERKRIMIKF, kf.IDKLIENTFURNITOR, kf.CELKF, kf.WEBPAGEKF, kf.AKTIVITETIKF, 
		 konvkoka.NRDOK, T_MODELAUTOMJETI.PERSHKRIMMODELI, T_QYTETI.QYTETIEMRI, a.KODIPOSTAR, T_NJESIADMINISTRATIVE.KODI, pk.KODI, pk.PERSHKRIMI, perd.PERDORUESUSERNAME, krijues.PERDORUESEMRI, krijues.PERDORUESMBIEMRI,
		 krijues.PERDORUESADRESA, krijues.PERDORUESFAX, m.MONEDHAKOD, n.KODNJESIA, T_TAKSAT.NORMAPERQINDJE, m2.MONEDHAKOD, a.ADRESA, nv.IDKATDOK, mentr.PERSHKRIMIMENYRETRANSPORTI, agj.EMRIAGJENTSHITJE,
		 agj.MBIEMRIAGJENTSHITJE, agj.TELAGJENTSHITJE, krijues.PERDORUESTEL, krijues.PERDORUESEMAIL, T_AUTOMJETE.TARGA, T_AUTOMJETE.MARKA, T_AUTOMJETE.KILOMETRA, T_TRANSPORTUES.EMERTIMI, T_TRANSPORTUES.ADRESA, 
		 T_TRANSPORTUES.TEL, T_TRANSPORTUES.NIPT, T_TRANSPORTUES.TARGA, kfl.NRREFERENCEKOKAFLETEKONTABEL, t.IDKODI, nvC.BRUTONETONIVELCMIMI, T_GARANCIA.KODGARANCIA, grkf.PERSHKRIMGRUPI, T_MONEDHA.MONEDHAKOD, 
		 T_TAKSAT.NORMAPERQINDJE, T_NIVELREGJISTRIMI.KODI, T_NIVELREGJISTRIMI.PERSHKRIMI, njesi.PERSHKRIMI, njesi.ADRESA, njesi.TELEFON, pk.ADRESA, m.IDMONEDHA, m.IDNDERMARJE, nd.IDNDERMARJE, T_KLIENTFURNITOR.EMERTIMIKF,
		 T_KODIFIKIMARTIKULLI.KODKODIFIKIMI, T_KODIFIKIMARTIKULLI.PERSHKRIMKODIFIKIMI, kodifikim2.KODKODIFIKIMI, k.NRPROJEKT, artFurnitor.EMERTIMIKF, T_NDERMARJE.IDNDERMARJE, tvshNdermarrje.NORMAPERQINDJE,
		 perd.PERDORUESEMRI, perd.PERDORUESMBIEMRI, T_GRUPIMDOKUMENTIKOKA.KODI, grupDok1.KODI, qyteti.QYTETIEMRI, T_TAKSAT.KODI, artTakse.NORMAPERQINDJE, k.TARGA, K.SHOFERI, a.ADRESA, n.idnjesia, art.LLOJIART, 
		 d1.KODDETAJIMARTIKULLI, d2.KODDETAJIMARTIKULLI, t.SHENIME, t.SHENIME2, t.ZBRITJEVLERE, k.PERQINDJEZBRITJE, T_NJESIADMINISTRATIVE.PERSHKRIMI, art.ORIGJINEARTIKULLI, nj1.PERSHKRIMNJESIA, nj2.PERSHKRIMNJESIA, 
		 t.LLOJZBRITJE, art.KODIDOGANORARTIKULLI, art.KODARTIKULLI, agj2.EMRIAGJENTSHITJE, agj2.MBIEMRIAGJENTSHITJE, agj3.EMRIAGJENTSHITJE, agj3.MBIEMRIAGJENTSHITJE, kf.DATELINDJAKF, njesi.EMAIL, #T_CMIMARTIKULLI.IDNJESIA, 
		 #T_CMIMARTIKULLI.CMIMI2, #T_CMIMARTIKULLI.CMIMI, #T_CMIMARTIKULLI.IDNJESIA2, k.EMERKLIENTI, kodbarArkiv.BARKODI, kodbarArkiv.ARKIVA, nv.KODI, nv.PERSHKRIMI, art.MARKA, art.SHASIA, T_KODBARI.PERSHKRIMI, t.DTMBARIMI, 
		 llogB.LLOGSHENIME5, T_NJESIADMINISTRATIVE.ADRESA,k.KERKUARNGA, k.IIC, k.NIVF, mat.PERSHKRIMMATURIMI,k.EIC,k.Procesi,k.eInvoiceType,t_operatore.KODI,T_DEGEADMINISTRATIVE.KODNJESIEBIZNES

ORDER BY IDSHITJETRUPI
				
PRINT 'KRYESOR: Fatura eshte permbledhese: ms(' + CAST(DATEDIFF (millisecond, @EXECTIME, GETDATE()) AS VARCHAR(200)) +')'; SET @EXECTIME = GETDATE()	
END		
ELSE
BEGIN
SELECT	-- Koka e Dokumentit te Shitjes		
QRCODE2 = nd.NDERMARJENIPT + ';' + nd.NDERMARJEPERSHK + ';' + k.NIVF + ';' +  CONVERT(VARCHAR(MAX),CONVERT(VARCHAR(10), K.DTFATURE, 104)) + ' ' + CONVERT(VARCHAR(MAX),CONVERT(TIME, k.DTKRIJIMIPAJISJE),8) + ';'
+ CONVERT(VARCHAR(MAX),ROUND(TOTALIMETVSHMEZBRITJE,2)) + ';' + (SELECT T_MONEDHA.MONEDHAKOD FROM T_MONEDHA WHERE k.IDMONEDHA = T_MONEDHA.IDMONEDHA) + ';' + (SELECT TOP 1 T_BANKA.NRLLOGARIBANKA FROM T_BANKA WHERE SHFAQNEEINVOICE = 1 AND LLOJARKABANKA = 1 AND T_BANKA.IDSTATUSDOK = 1 AND T_BANKA.IDNDERMARJE = @IDNDERMARJE ) + ';',
URL=REPLACE(CONCAT('https://efiskalizimi-app.tatime.gov.al/invoice-check/#/verify?','iic=',IIC,'&','tin=',nd.NDERMARJENIPT,'&','crtd=', CASE WHEN ((SELECT FORMAT(SYSDATETIMEOFFSET(), 'zzz')) = '+00:00') then  CONVERT(VARCHAR(50), TODATETIMEOFFSET (CONVERT(DATETIMEOFFSET(0),CAST((SELECT CONVERT(VARCHAR(10), K.DTFATURE, 111)) + ' ' +CONVERT(VARCHAR(10),(SELECT CONVERT(TIME,CONVERT(VARCHAR(50), TODATETIMEOFFSET(k.DTKRIJIMIPAJISJE,(SELECT FORMAT(SYSDATETIMEOFFSET(), 'zzz')))AT TIME ZONE 'UTC' ,126)))) AS datetimeoffset) , 126),(SELECT FORMAT(SYSDATETIMEOFFSET(), 'zzz')))  AT TIME ZONE 'UTC', 126)
ELSE CONVERT(VARCHAR(50), TODATETIMEOFFSET (CONVERT(DATETIMEOFFSET(0),CAST((SELECT CONVERT(VARCHAR(10), K.DTFATURE, 111)) + ' ' +CONVERT(VARCHAR(10),(SELECT CONVERT(TIME,CONVERT(VARCHAR(50), TODATETIMEOFFSET(k.DTKRIJIMIPAJISJE,(SELECT FORMAT(SYSDATETIMEOFFSET(), 'zzz'))),126)))) AS datetimeoffset) , 126),(SELECT FORMAT(SYSDATETIMEOFFSET(), 'zzz')))  AT TIME ZONE 'Central European Standard Time', 126) END
,'&','prc=') + STR(TOTALIMETVSHMEZBRITJE*KURSI,LEN((TOTALI-k.ZBRITJE)*KURSI) + 3,2),' ',''),
LLOGARITEBANKARE = (STUFF(
                        (   
						SELECT  CONVERT(NVARCHAR(max), ' '+ EMERBANKA + ' | ' + NRLLOGARIBANKA) + '                                                                                                                                                                                                                                                '
                            FROM T_BANKA 
                            WHERE SHFAQNEEINVOICE = 1 AND LLOJARKABANKA = 1 AND T_BANKA.IDSTATUSDOK = 1 AND T_BANKA.IDNDERMARJE = @IDNDERMARJE
                            FOR xml path('')
                        )
                        , 1
                        , 1
                        , '')),
k.NRDOK, m.MONEDHAKOD, k.NRSERIAL,  SHENIME2 = k.SHENIME2, k.DTDOK, k.DTKRIJIMI, k.TOTALIMETVSHMEZBRITJE, k.PERQINDJEZBRITJE, k.ZBRITJE, TOTALI = ROUND(k.TOTALI,2), TVSHTOTAL = k.TVSH, k.KURSI, k.NRPROJEKT, k.IDMENYREPAGESE, 
PershkrimiKokaShitje = k.PERSHKRIMI, nv.IDKATDOK, KODI1 = nv.KODI, PERSHKRIMNIVELI = nv.PERSHKRIMI, KODKONFIGAMBJENTE=@KODKONFIGAMBJENTE, kfl.NRREFERENCEKOKAFLETEKONTABEL, KODIGRUP2 = T_GRUPIMDOKUMENTIKOKA.KODI, kodGrupDok1 = grupDok1.KODI,k.IIC,k.NIVF,k.EIC,TipiEinvoice = (SELECT KODI+PERSHKRIMI FROM T_TIPIEINVOICE WHERE ID = k.eInvoiceType),Procesi = (SELECT KODI+PERSHKRIMI FROM T_PROCESI WHERE ID = k.Procesi),StatusiFiskalizuar = (case when k.NIVF = '' then 'Jo fiskalizuar' ELSE 'Fiskalizuar' END),TotaliPaTvsh = (k.Totali - k.TVSH),
CASE WHEN IDMENYREPAGESE=5 THEN 'Faturë me para në dorë' ELSE 'Noncash' END as MENYREPAGESE
						
-- Klienti
, k.AFATIKOHOR, DATEMATURIMI = k.DTMATURIMI, diteMaturimi = CASE WHEN isnull(k.DTMATURIMI,0)=0 THEN 0 ELSE DATEDIFF(DAY,k.DTDOK,k.DTMATURIMI) END
, KODIKF = kf.KODKLIENTFURNITOR, kf.EMERTIMIKF, EMERKERKRIMIKF = kf.EMERKERKRIMIKF, kf.NIPTKF, LICENCAKF = kf.LICENCA, NRTVSHKF = kf.NRTVSH, kf.LLOGARIBANKAREKF, kf.CELKF, kf.TELKF, kf.FAXKF, kf.EMAILKF, T_QYTETI.QYTETIEMRI, kf.SHTETIKF, kf.DATELINDJAKF, kodpostar = T_QYTETI.QYTETIEMRI+' '+a.KODIPOSTAR, ADRESA = ISNULL(a.ADRESA,''), adresakf = a.ADRESA	
, grkf.PERSHKRIMGRUPI, monedha_kf = T_MONEDHA.MONEDHAKOD, detyrimi = @KLIENTGJENDJE, detyrimi_mb = @KLIENTGJENDJEMB, WEBPAGEKF = kf.WEBPAGEKF, AKTIVITETIKF = kf.AKTIVITETIKF  ,k.KERKUARNGA,mat.PERSHKRIMMATURIMI
						
-- Transporti
, k.ADRESAFATURIMIT, k.ADRESADERGIMIT, k.EMERKLIENTI, k.KONTAKTI, k.MARRESI, k.NIPTK, k.DTTRANSPORTIMI, transportuesi = T_TRANSPORTUES.EMERTIMI, transp_adresa = T_TRANSPORTUES.ADRESA, transp_tel = T_TRANSPORTUES.TEL, transp_nipt = T_TRANSPORTUES.NIPT, transp_Targa = T_TRANSPORTUES.TARGA
, k.KILOMETRAAUTO, TARGAKSH = k.TARGA, SHOFERIKSH = K.SHOFERI,  TARGA = T_AUTOMJETE.TARGA, T_AUTOMJETE.MARKA, T_AUTOMJETE.KILOMETRA, T_MODELAUTOMJETI.PERSHKRIMMODELI, MENYRELIFERIMI = mentr.PERSHKRIMIMENYRETRANSPORTI ,T_OPERATORE.KODI  as KODIOPERATORIT
						
						
-- Trupi i Dokumentit te Shitjes 
, t.IDSHITJETRUPI, t.IDLLOJVEPRIMI, t.KODI, t.PERSHKRIMI, t.SASIA , t.CMIMI, t.VLEFTAPATVSH, t.VLEFTAMETVSH, TVSHKODI = T_TAKSAT.KODI, Tvsh1 = T_TAKSAT.NORMAPERQINDJE, NivelTvshTrupi = ISNULL(T_TAKSAT.NORMAPERQINDJE,0)*0.01, tvsh = ISNULL((T_TAKSAT.NORMAPERQINDJE/100),0), CMIMIMETVSH = (t.CMIMI*(1+ISNULL(T_TAKSAT.NORMAPERQINDJE,0)*0.01))
, CMIMIPATVSHMEZBRITJE = (t.CMIMI*(1-t.ZBRITJE/100)), VLEFTAPAZBRITJE = t.SASIA*t.CMIMI, t.LLOJZBRITJE, ZBRITJEPERQ = t.ZBRITJE, t.ZBRITJEVLERE, ZBRITJETRUPIPERSKONTO = CASE WHEN (1-t.ZBRITJE/100)<>0 THEN (t.VLEFTAMETVSH*t.ZBRITJE/100)/(1-t.ZBRITJE/100) ELSE t.ZBRITJEVLERE END
, PERSHKRIMNJESIA = n.KODNJESIA, t.GJERESI, t.GJATESI, t.SASIPERMASE, PERSHK_SHENIME = t.PERSHKRIMI+' '+t.SHENIME, t.SHENIME, TRUPSHENIME = t.SHENIME, TRUPSHENIME2 = t.SHENIME2
, llog.EMERLLOGARI_sq, llog.EMERLLOGARI_en, t.DTMBARIMI,llogB.LLOGSHENIME5
						
-- Artikujt e trupit te dokumentit
, t.IDKODI AS IDARTIKULLI, lloji = ISNULL(art.LLOJIART,1), art.KODARTIKULLI, art.PERSHKRIMARTIKULLI, art.PERSHKRIMIANGARTIKULLI, art.KODIDOGANORARTIKULLI, art.ORIGJINEARTIKULLI, art.PERSHKRIMTEFURNITORI, art.GARANCIA AS AfatGarancie, art.VENDODHJEARTIKULLI, art.PESHABRUTOARTIKULLI, art.PESHANETOARTIKULLI, art.MINIMUMARTIKULLI, art.MARKA AS MARKE, art.SHASIA
, TVSHARTIKULLI = artTakse.NORMAPERQINDJE, NJESI1 = nj1.PERSHKRIMNJESIA, NJESI2 = nj2.PERSHKRIMNJESIA, koeficienti = art.KOEFICENTARTIKULLI, koeficenti = CASE WHEN art.NJESI1ARTIKULLI = t.IDNJESIA THEN 1 ELSE art.KOEFICENTARTIKULLI END	
, serialart = d1.KODDETAJIMARTIKULLI, detajim1 = ISNULL(d1.KODDETAJIMARTIKULLI, ''), detajim2 = ISNULL(d2.KODDETAJIMARTIKULLI, ''), T_KODIFIKIMARTIKULLI.KODKODIFIKIMI, T_KODIFIKIMARTIKULLI.PERSHKRIMKODIFIKIMI, KODKODIFIKIMI2 = kodifikim2.KODKODIFIKIMI, KODBARI = kodbarArkiv.BARKODI, arkiva_path = kodbarArkiv.ARKIVA, LlojGarancie = T_GARANCIA.KODGARANCIA, artFurnitoriKryesor = artFurnitor.EMERTIMIKF 
						
-- Agjentet e shitjeve
, agj.EMRIAGJENTSHITJE, agj.MBIEMRIAGJENTSHITJE, EmerMbiemer = agj.EMRIAGJENTSHITJE+' '+agj.MBIEMRIAGJENTSHITJE, agj.TELAGJENTSHITJE, EMERMBIEMER2 = agj2.EMRIAGJENTSHITJE+' '+agj2.MBIEMRIAGJENTSHITJE, EMERMBIEMER3 = agj3.EMRIAGJENTSHITJE+' '+agj3.MBIEMRIAGJENTSHITJE  					
						
-- Dege/NjesiAdministrative/Pike Shitje Furnizimi
, PershkrimNjesiAdm = T_DEGEADMINISTRATIVE.PERSHKRIMI,kodBiznesi = T_DEGEADMINISTRATIVE.KODNJESIEBIZNES, kodmagazina = T_NJESIADMINISTRATIVE.KODI,T_NJESIADMINISTRATIVE.ADRESA as Adresadok, pershkrimMagazina = njesi.PERSHKRIMI, adresaMagazina = njesi.ADRESA,telMagazina = njesi.TELEFON, emailMagazina = njesi.EMAIL, PIKESHITJE = pk.KODI, PIKESHITJEPERSHKRIMI = pk.PERSHKRIMI, ADRESAPIKESHITJEFURNIZIMI = pk.ADRESA
						
-- Userat
, PERDORUESI = k.IDPERDORUESI, perd.PERDORUESUSERNAME, EmerMbiemerPerdorues = perd.PERDORUESEMRI + ' ' + perd.PERDORUESMBIEMRI, idkrijuesi = k.IDKRIJUESI, Krijuesi = krijues.PERDORUESEMRI, MbiemerKrij = krijues.PERDORUESMBIEMRI, krijues.PERDORUESADRESA, krijues.PERDORUESFAX, krijues.PERDORUESTEL, krijues.PERDORUESEMAIL
						
-- Ndermarrja
, KODINDERMARJE = nd.NDERMARJEKODI, nd.NDERMARJEPERSHK, MONEDHANDERMARJE = m2.MONEDHAKOD, nd.NDERMARJEKODIFISK, nd.NDERMARJENIPT, NIPTnd = nd.NDERMARJENIPT, NDERMARJETVSH = nd.NRTVSH, nd.NDERMARJELICEN, nd.NDERMARJETEL, nd.NDERMARJEFAX, nd.NDERMARJEMAIL, nd.NDERMARJEVEND, NdermQyteti = qyteti.QYTETIEMRI,
							
-- Specifike per kliente, duhet te gjenden se kush i perdor qe te mos llogariten per te gjithe
  CMIMIPATVSH = CASE WHEN isnull(nvc.BRUTONETONIVELCMIMI, 0) = 0 THEN t.cmimi WHEN (isnull(nvc.BRUTONETONIVELCMIMI, 0) = 1 ) THEN (t.CMIMI / (1 + (isNull(artTakse.NORMAPERQINDJE, 0) * 0.01))) END,
  VleraMbetur = CASE WHEN k.TOTALIMETVSHMEZBRITJE > 0 THEN ROUND(k.TOTALIMETVSHMEZBRITJE - @VLERALIDHUR, 2) ELSE ROUND(k.TOTALIMETVSHMEZBRITJE + @VLERALIDHUR, 2) END,
  StatusVleraMbetur = CASE WHEN ROUND(@VLERALIDHUR, 2) = 0 THEN 'E Hapur' WHEN ROUND(k.TOTALIMETVSHMEZBRITJE - @VLERALIDHUR, 2) > 0 THEN 'E Pjesshme' WHEN ROUND(k.TOTALIMETVSHMEZBRITJE - @VLERALIDHUR, 2) = 0 THEN 'E Mbyllur' ELSE 'E Tejkaluar' END
		
-- magazina = @MAGKODIGJENERUARNGASHITJA, MagPershkTeke = @MAGAZINA, TopMagPershkrim = COALESCE(njesi.PERSHKRIMI, T_NJESIADMINISTRATIVE.PERSHKRIMI, '')						
--, CMIMBAZEBlerje = CASE WHEN T_CMIMARTIKULLI.IDNJESIA=n.IDNJESIA THEN CASE ISNULL([T_CMIMARTIKULLI].CMIMI,'') WHEN 0 THEN '' ELSE CONVERT(VARCHAR, [T_CMIMARTIKULLI].CMIMI) END WHEN T_CMIMARTIKULLI.IDNJESIA2=n.IDNJESIA THEN CASE ISNULL(cmimi2, 0) WHEN 0 THEN '' ELSE CONVERT(VARCHAR, CMIMI2) END ELSE '' END 
--, BRUTONETONIVELCMIMI = ISNULL(nvC.BRUTONETONIVELCMIMI, 0),					
--, NrDokKonv = @DOKKONVERTUAR, case  isnull(@DOKKONVERTUAR,'') when ''  then '' else @DOKKONVERTUAR + '/' end as NrDokKonvRec,NRDOKREFERUAR = konvkoka.NRDOK, klientiNgaShitjeKonv = T_KLIENTFURNITOR.EMERTIMIKF, DETYRIMIUSHARK = @KLIENTGJENDJEUSH, 			
--, KURSIIDTDOKFATURE = @KURSIDATAFUNDITEUR, KURSIIDTDOKFATURE2 = @KURSIDATAFUNDITUSD, vleraLek = @VLERALIKUIDUARLEK, vleraEur = @VLERALIKUIDUAREUR	
--, GJENDJA ='', DIFERENCA='', ARTNJESIA=''						 
--, DATEAKTIVIZIMI=NULL, SFDL=NULL, CILDL=NULL, AXDL=NULL, SFDA=NULL, CILDA=NULL, AXDA=NULL, SFML=NULL, CILML=NULL, AXML=NULL, SFMA=NULL, CILMA=NULL, AXMA=NULL, DIST_INTERPUPILARE=NULL
--, SASIAM3 = 0, GJENDJAMQ = 0, GJENDJAMK = 0  ,  isnull( @DTKRIJIMI_FILLESTARE,k.DTKRIJIMI)as DTKRIJIMIFILLESTARE,isnull(T_KODBARI.PERSHKRIMI ,'')as BARKODDOK

FROM ( SELECT NRDOK, NRSERIAL, SHENIME2, DTDOK, DTKRIJIMI,DTFATURE,DTKRIJIMIPAJISJE, TOTALIMETVSHMEZBRITJE, PERQINDJEZBRITJE, ZBRITJE, TOTALI, TVSH, KURSI, NRPROJEKT, IDMENYREPAGESE, PERSHKRIMI, KERKUARNGA, AFATIKOHOR, DTMATURIMI, KILOMETRAAUTO, 
              TARGA, SHOFERI, ADRESAFATURIMIT, ADRESADERGIMIT, EMERKLIENTI, KONTAKTI, MARRESI, NIPTK, DTTRANSPORTIMI, IDPERDORUESI, IDKRIJUESI, IDDEGEADMINISTRATIVE, IDAUTOMJETI, IDSHITJEKOKA, IDKONFIGAMBJENTE, IDMONEDHA,
		      IDPIKESHITJEFURNIZIMI, IDMENYRETRANSPORT, IDTRANSPORTUES, IDNDERM, IDKLIENTFURNITOR, IDNIVEL, IDAGJENT, IDAGJENTI2, IDAGJENTI3, IDGRUP1, IDGRUP2, IDHISTORIk = 0, LIDHUR = 0 ,iic,NIVF,idarka,IDOPERATOR,EIC,Procesi,eInvoiceType
       FROM T_KOKASHITJE 
       WHERE IDSHITJEKOKA = @idfatura AND @lidhur = 0 
       UNION ALL
       SELECT NRDOK, NRSERIAL, SHENIME2, DTDOK, DTKRIJIMI,DTFATURE,DTKRIJIMIPAJISJE, TOTALIMETVSHMEZBRITJE, PERQINDJEZBRITJE, ZBRITJE, TOTALI, TVSH, KURSI, NRPROJEKT, IDMENYREPAGESE, PERSHKRIMI, KERKUARNGA, AFATIKOHOR, DTMATURIMI, KILOMETRAAUTO, 
              TARGA, SHOFERI, ADRESAFATURIMIT, ADRESADERGIMIT, EMERKLIENTI, KONTAKTI, MARRESI, NIPTK, DTTRANSPORTIMI, IDPERDORUESI, IDKRIJUESI, IDDEGEADMINISTRATIVE, IDAUTOMJETI, IDSHITJEKOKA, IDKONFIGAMBJENTE, IDMONEDHA,
		      IDPIKESHITJEFURNIZIMI, IDMENYRETRANSPORT, IDTRANSPORTUES, IDNDERM, IDKLIENTFURNITOR, IDNIVEL, IDAGJENT, IDAGJENTI2, IDAGJENTI3, IDGRUP1, IDGRUP2, IDHISTORIK, LIDHUR,IIC,NIVF,idarka,IDOPERATOR,EIC,Procesi,eInvoiceType
       FROM T_KOKASHITJEHISTORIK 
       WHERE ((IDSHITJEKOKA = @idfatura AND @lidhur = 0 AND @lidhur = LIDHUR) OR (IDHISTORIK = @IDHISTORIK AND @lidhur = 1 AND @lidhur = LIDHUR))
     ) AS k
INNER JOIN ( SELECT IDSHITJEKOKA, IDSHITJETRUPI, KODI, IDKODI, IDLLOJVEPRIMI, PERSHKRIMI, SASIA, CMIMI, TVSH, VLEFTAPATVSH, VLEFTAMETVSH, ZBRITJE, LLOJZBRITJE, ZBRITJEVLERE, GJERESI, GJATESI,
                  SASIPERMASE, SHENIME, SHENIME2, DTMBARIMI, IDNJESIA, IDTRUPIKONVERTIMI, IDTRUPIKONVERTIMBLERJE, IDBARKODI, IDMAGAZINA, IDDETAJIMART, IDDETAJIMART2, IDHISTORIK = 0, IDKOKAHISTORIK = 0, LIDHUR = 0 
             FROM T_TRUPISHITJE
             WHERE IDSHITJEKOKA = @idfatura AND @lidhur = 0 
             UNION ALL 
             SELECT IDSHITJEKOKA, IDSHITJETRUPI, KODI, IDKODI, IDLLOJVEPRIMI, PERSHKRIMI, SASIA, CMIMI, TVSH, VLEFTAPATVSH, VLEFTAMETVSH, ZBRITJE, LLOJZBRITJE, ZBRITJEVLERE, GJERESI, GJATESI,
                  SASIPERMASE, SHENIME, SHENIME2, DTMBARIMI, IDNJESIA, IDTRUPIKONVERTIMI, IDTRUPIKONVERTIMBLERJE, IDBARKODI, IDMAGAZINA, IDDETAJIMART, IDDETAJIMART2, IDHISTORIK, IDKOKAHISTORIK, LIDHUR  
             FROM T_TRUPISHITJEHISTORIK 
             WHERE ((IDSHITJEKOKA = @idfatura AND @lidhur = 0 AND @lidhur = LIDHUR) OR (IDKOKAHISTORIK = @IDHISTORIK AND @lidhur = 1 AND @lidhur = LIDHUR))
           ) AS t ON t.IDSHITJEKOKA = k.IDSHITJEKOKA
						
-- Te dhena per ndermarrjen
LEFT OUTER JOIN T_NDERMARJE				nd			ON nd.IDNDERMARJE = k.IDNDERM
LEFT OUTER JOIN T_MONEDHA				m2			ON nd.NDERMARJEMON = m2.IDMONEDHA
LEFT OUTER JOIN T_QYTETI				qyteti		ON nd.NDERMARJAQYTETI = qyteti.IDQYTETI 

-- Te dhena per koken e dokumentit
LEFT OUTER JOIN T_DEGEADMINISTRATIVE				ON T_DEGEADMINISTRATIVE.IDDEGEADMINISTRATIVE = k.IDDEGEADMINISTRATIVE
LEFT OUTER JOIN T_MONEDHA				m			ON k.IDMONEDHA = m.IDMONEDHA 
LEFT OUTER JOIN T_AUTOMJETE							ON k.IDAUTOMJETI = T_AUTOMJETE.IDAUTOMJETI
LEFT OUTER JOIN T_MODELAUTOMJETI					ON T_AUTOMJETE.MODELAUTOMJETI = T_MODELAUTOMJETI.IDMODELI 
LEFT OUTER JOIN T_PIKESHITJEFURNIZIMI	pk			ON k.IDPIKESHITJEFURNIZIMI = pk.IDPIKESHITJEFURNIZIMI
LEFT OUTER JOIN T_MENYRATRANSPORTI		mentr		ON k.IDMENYRETRANSPORT = mentr.IDMENYRETRANSPORTI
LEFT OUTER JOIN T_TRANSPORTUES						ON k.IDTRANSPORTUES = T_TRANSPORTUES.IDTRANSPORTUES
LEFT OUTER JOIN t_operatore                         ON K.IDOPERATOR=t_operatore.IDOPERATOR
LEFT OUTER JOIN T_PERDORUESI			perd		ON k.IDPERDORUESI = perd.IDPERDORUES
LEFT OUTER JOIN T_PERDORUESI			krijues		ON k.IDKRIJUESI = krijues.IDPERDORUES
LEFT OUTER JOIN T_NIVELREGJISTRIMI		nv			ON k.IDNIVEL = nv.IDNIVEL
LEFT OUTER JOIN T_AGJENTSHITJE			agj			ON k.IDAGJENT = agj.IDAGJENTSHITJE
LEFT OUTER JOIN T_AGJENTSHITJE			agj2		ON k.IDAGJENTI2 = agj2.IDAGJENTSHITJE
LEFT OUTER JOIN T_AGJENTSHITJE			agj3		ON k.IDAGJENTI3 = agj3.IDAGJENTSHITJE
LEFT OUTER JOIN T_GRUPIMDOKUMENTIKOKA	grupDok1	ON k.IDGRUP1 = grupDok1.IDGRUPIMKOKA
LEFT OUTER JOIN T_GRUPIMDOKUMENTIKOKA				ON k.IDGRUP2 = T_GRUPIMDOKUMENTIKOKA.IDGRUPIMKOKA
LEFT OUTER JOIN T_KOKAFLETEKONTABEL		kfl			ON k.IDSHITJEKOKA = kfl.IDGJENERUES AND k.IDKONFIGAMBJENTE = kfl.IDKONFIGGJENERUES
LEFT OUTER JOIN T_KOKAMAGAZINA			tk			ON k.IDSHITJEKOKA = tk.IDGJENERUES AND k.IDKONFIGAMBJENTE = tk.IDKONFIGGJENERUES
LEFT OUTER JOIN T_NJESIADMINISTRATIVE	njesi		ON njesi.IDNJESIADM = tk.IDMAG 

-- Te dhena per klientin
LEFT OUTER JOIN T_KLIENTFURNITOR		kf			ON kf.IDKLIENTFURNITOR = k.IDKLIENTFURNITOR
LEFT OUTER JOIN T_LLOGARI							ON kf.IDLLOGARI = T_LLOGARI.IDLLOGARI
LEFT OUTER JOIN T_MONEDHA							ON T_MONEDHA.IDMONEDHA = T_LLOGARI.MONEDHA
LEFT OUTER JOIN T_GRUPEKF				grkf		ON kf.GRUPIM1KF = grkf.IDGRUPI
LEFT OUTER JOIN T_QYTETI							ON kf.QYTETIKF = T_QYTETI.IDQYTETI
LEFT OUTER JOIN T_ADRESAKLIENTFURNITOR	a			ON kf.IDKLIENTFURNITOR = a.IDKLIENTFURNITOR AND a.IDTIPADRESE = 1
LEFT OUTER JOIN T_NIVELCMIMI			nvC			ON kf.IDNIVELCMIMI = nvC.IDNIVELCMIMI 
LEFT OUTER JOIN T_MATURIMI		mat			ON kf.MATURIMIKF = mat.IDMATURIMI
-- Te dhena per trupin e dokumentit
LEFT OUTER JOIN T_NJESIADMINISTRATIVE				ON T_NJESIADMINISTRATIVE.IDNJESIADM = t.IDMAGAZINA
LEFT OUTER JOIN T_TAKSAT							ON t.TVSH = T_TAKSAT.IDTAKSA
LEFT OUTER JOIN T_ARTIKULLI				art			ON t.IDKODI = art.IDARTIKULLI AND t.IDLLOJVEPRIMI = 1
LEFT OUTER JOIN T_LLOGARI llogB                     ON llogB.IDLLOGARI=art.IDLLOGARIBLERJE
LEFT OUTER JOIN #ARTIKUJ				kodbarArkiv	ON t.IDKODI = kodbarArkiv.IDARTIKULLI
LEFT OUTER JOIN T_NJESIARTIKULLI		n			ON t.IDNJESIA = n.IDNJESIA
LEFT OUTER JOIN T_NJESIARTIKULLI		nj1			ON art.NJESI1ARTIKULLI = nj1.IDNJESIA
LEFT OUTER JOIN T_NJESIARTIKULLI		nj2			ON art.NJESI2ARTIKULLI = nj2.IDNJESIA
LEFT OUTER JOIN T_TAKSAT				artTakse	ON art.IDTVSH = artTakse.IDTAKSA
LEFT OUTER JOIN T_KLIENTFURNITOR		artFurnitor	ON art.IDFURNITORIKRYESOR = artFurnitor.IDKLIENTFURNITOR
LEFT OUTER JOIN T_KODIFIKIMARTIKULLI				ON art.KODIFIKIMI1ARTIKULLI = T_KODIFIKIMARTIKULLI.IDKODIFIKIMI 
LEFT OUTER JOIN T_KODIFIKIMARTIKULLI	kodifikim2	ON art.KODIFIKIMI2ARTIKULLI = kodifikim2.IDKODIFIKIMI
LEFT OUTER JOIN T_DETAJIMARTIKULLI		d1			ON t.IDDETAJIMART = d1.IDDETAJIMARTIKULLI
LEFT OUTER JOIN T_DETAJIMARTIKULLI		d2			ON t.IDDETAJIMART2 = d2.IDDETAJIMARTIKULLI
LEFT OUTER JOIN T_GARANCIA							ON art.IDLLOJGARANCIA = T_GARANCIA.IDLLOJGARANCIA
LEFT OUTER JOIN T_LLOGARI				llog		ON t.IDKODI = llog.IDLLOGARI AND t.IDLLOJVEPRIMI = 3

LEFT OUTER JOIN ( SELECT IDSHITJEKOKA, IDSHITJETRUPI, IDHISTORIK = 0, IDKOKAHISTORIK = 0, LIDHUR = 0 
                  FROM T_TRUPISHITJE 
                  WHERE IDSHITJEKOKA = @idfatura AND @lidhur = 0 
                  UNION ALL 
                  SELECT IDSHITJEKOKA, IDSHITJETRUPI, IDHISTORIK, IDKOKAHISTORIK, LIDHUR
                  FROM T_TRUPISHITJEHISTORIK 
                  WHERE ((IDSHITJEKOKA = @idfatura AND @lidhur = 0 AND @lidhur = LIDHUR) OR (IDKOKAHISTORIK = @IDHISTORIK AND @lidhur = 1 AND @lidhur = LIDHUR))
                ) AS SHITJETRUPI ON t.IDTRUPIKONVERTIMBLERJE = SHITJETRUPI.IDSHITJETRUPI
LEFT OUTER JOIN ( SELECT IDSHITJEKOKA, IDSHITJETRUPI, IDHISTORIK = 0, IDKOKAHISTORIK = 0, LIDHUR = 0 
                  FROM T_TRUPISHITJE 
                  WHERE IDSHITJEKOKA = @idfatura AND @lidhur = 0 
                  UNION ALL 
                  SELECT IDSHITJEKOKA, IDSHITJETRUPI, IDHISTORIK, IDKOKAHISTORIK, LIDHUR 
                  FROM T_TRUPISHITJEHISTORIK 
                  WHERE ((IDSHITJEKOKA = @idfatura AND @lidhur = 0 AND @lidhur = LIDHUR) OR (IDKOKAHISTORIK = @IDHISTORIK AND @lidhur = 1 AND @lidhur = LIDHUR))
                ) AS konvtrupi ON konvtrupi.IDSHITJETRUPI = t.IDTRUPIKONVERTIMI
LEFT OUTER JOIN ( SELECT IDSHITJEKOKA, NRDOK, IDHISTORIK = 0, LIDHUR = 0 
                  FROM T_KOKASHITJE 
                  WHERE IDSHITJEKOKA = @idfatura AND @lidhur = 0 
                  UNION ALL 
                  SELECT IDSHITJEKOKA, NRDOK, IDHISTORIK, LIDHUR 
                  FROM T_KOKASHITJEHISTORIK 
                  WHERE ((IDSHITJEKOKA = @idfatura AND @lidhur = 0 AND @lidhur = LIDHUR) OR (IDHISTORIK = @IDHISTORIK AND @lidhur = 1 AND @lidhur = LIDHUR))
                ) AS konvkoka ON konvkoka.IDSHITJEKOKA = konvtrupi.IDSHITJEKOKA
LEFT OUTER JOIN ( SELECT IDSHITJEKOKA, IDKLIENTFURNITOR, IDHISTORIK = 0, LIDHUR = 0
                  FROM T_KOKASHITJE 
                  WHERE IDSHITJEKOKA = @idfatura AND @lidhur = 0 
                  UNION ALL 
                  SELECT IDSHITJEKOKA, IDKLIENTFURNITOR, IDHISTORIK, LIDHUR 
                  FROM T_KOKASHITJEHISTORIK 
                  WHERE ((IDSHITJEKOKA = @idfatura AND @lidhur = 0 AND @lidhur = LIDHUR) OR (IDHISTORIK = @IDHISTORIK AND @lidhur = 1 AND @lidhur = LIDHUR))
                ) AS konvertuarNgaKokaSh ON SHITJETRUPI.IDSHITJEKOKA = konvertuarNgaKokaSh.IDSHITJEKOKA
LEFT OUTER JOIN T_KODBARI ON T_KODBARI.IDKODBARI = t.IDBARKODI	
LEFT OUTER JOIN T_KLIENTFURNITOR ON T_KLIENTFURNITOR.IDKLIENTFURNITOR = konvertuarNgaKokaSh.IDKLIENTFURNITOR						
LEFT OUTER JOIN #T_CMIMARTIKULLI ON #T_CMIMARTIKULLI.IDARTIKULLI = t.IDKODI
left join t_banka on t_banka.idbanka=k.idarka
ORDER BY IDSHITJETRUPI
			
PRINT 'KRYESOR: Fatura select: ms(' + CAST(DATEDIFF (millisecond, @EXECTIME, GETDATE()) AS VARCHAR(200)) +')'; SET @EXECTIME = GETDATE()
END
		
COMMIT TRAN 
END -- END BEGIN MARRJA E TE DHENAVE JO NE SP TE VECANTA
	
END -- END BEGIN FORMAT PRINTIMI REAL (JO TEST)
PRINT 'KOHA TOTAL: ms(' + CAST(DATEDIFF (millisecond, @TIMESTAMPFILLO, GETDATE()) AS VARCHAR(200)) +')'
END
GO
IF OBJECT_ID(N'dbo.PRC_RAP_FORMATEPRINTIMI_TEST') IS NOT NULL DROP PROCEDURE [dbo].[PRC_RAP_FORMATEPRINTIMI_TEST];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROCEDURE  [dbo].[PRC_RAP_FORMATEPRINTIMI_TEST]

AS

SELECT             
                   --PRC_RAP_FATURA--
                'test' AS PershkrimNjesiAdm , 
			'test' KILOMETRAAUTO, 'test' KONTAKTI, 'test' PERSHKRIMMODELI,
			'test' AS kodpostar, 
			'test' AS kodmagazina, 
			'test' AS pershkrimMagazina,  
			'test' AS adresaMagazina,  
			'test' AS telMagazina, 
			'test' AS emailMagazina, 
			'test'DTKRIJIMI, 
			CONVERT(datetime,'01/01/1999') AS DATEMATURIMI,
			 0 AS NRSERIAL,
			'test' AS PIKESHITJE, 
			'test' AS PIKESHITJEPERSHKRIMI,
			0 TOTALI, 
			0 ZBRITJE, 
			0 AS TVSHTOTAL,
			0 KURSI,
			0 AS KURSIIDTDOKFATURE,
			'test' AS PERDORUESI, 
			'test' AS serialart,  
			'test' PERSHKRIMTEFURNITORI, 
			'test' PERSHKRIMIANGARTIKULLI, 
			'test' KODKODIFIKIMI, 
			'test' PERSHKRIMKODIFIKIMI, 
			'test' AS KODKODIFIKIMI2,
			0 IDLLOJVEPRIMI, 
			'test' EMERLLOGARI_1, 
			'test' EMERLLOGARI_2, 
			'test' PERDORUESUSERNAME, 
			0 AS idkrijuesi, 
			'test' AS Krijuesi,
			'test' AS MbiemerKrij,
			'test' PERDORUESADRESA,
			'test' PERDORUESFAX,  
			'test' MONEDHAKOD, 
			'test' KODI, 
			'test' PERSHKRIMI,
			'test' PERSHK_SHENIME, 
			'test' PERSHKRIMNJESIA, 
			0 CMIMI, 
			0 AS VLEFTAPATVSH, 
			0 AS VLEFTAPAZBRITJE, 
			0 AS tvsh, 
			0 AS VLEFTAMETVSH,
			'test' NDERMARJEPERSHK, 
			'test' NDERMARJEKODIFISK, 
			'test' NDERMARJENIPT, 
			'test' NDERMARJEVEND, 
			'test' NDERMARJETEL,
			'test' NDERMARJEFAX,
			'test' AS MONEDHANDERMARJE, 
			'test' NIPTKF, 
			'test' TELKF,  
			'test' FAXKF, 
			'test' LLOGARIBANKAREKF, 
			'test' AS ADRESA, 
			0 AS IDKATDOK, 
			'test' NDERMARJEVEND,
			'test' NDERMARJEMAIL, 
			'test' EMAILKF, 
			'test' SHTETIKF, 
			'test' AS LICENCAKF, 
			'test' AS PershkrimiKokaShitje, 
			'test' AS KODIKF, 
			'test' AS KODINDERMARJE,
			0 AS ZBRITJEPERQ,
			0 AS ZBRITJETRUPIPERSKONTO,
			0 IDMENYREPAGESE, 
			'test' AS NIPTnd, 
			0 AS NDERMARJETVSH,
			'test' AS NDERMARJELICENC,
			'test' ADRESAFATURIMIT,
			'test' AS MENYRELIFERIMI, 
			'test' EMRIAGJENTSHITJE, 
			'test' MBIEMRIAGJENTSHITJE, 
			'test' AS EmerMbiemer, 
			'test' TELAGJENTSHITJE,
			'test' AS NRTVSHKF,
			'test' AS EMERKERKRIMIKF,
			'test' ADRESADERGIMIT,
			0  AS TOTALIMETVSHMEZBRITJE, 
			0 AS GJERESI, 
			0 AS GJATESI, 
			0 AS SASIPERMASE, 
			'test' AS PERDORUESTEL, 
			'test' AS PERDORUESEMAIL,
			'test' AS TARGA, 
			'test' AS MARKA, 
			'test' AS KILOMETRA, 
			'test' AS transportuesi, 
			'test' AS transp_adresa, 
			'test' AS transp_tel, 
			'test' AS transp_nipt, 
			'test' AS transp_Targa,	
			'test' AS NIPTK,					
			'test' AS MARRESI,			
			'test' AS kodbari,
			'test' AS StatusVleraMbetur,
			'test' NRREFERENCEKOKAFLETEKONTABEL,
			0 AS VleraMbetur,
			0 AS BRUTONETONIVELCMIMI,
			0 AS AfatGarancie,
			'test' AS LlojGarancie,
			'test' AS PERSHKRIMGRUPI,
			'test' AS SHENIME,
			'test' AS NrDokKonv,
			0 AS detyrimi ,
			0 AS detyrimi_mb ,
			0 AS DETYRIMIUSHARK ,
			'test' AS monedha_kf,
			0 AS koeficenti,
			0 AS Tvsh1 ,
			'test' AS detajim1,
			'test' AS detajim2,
			'test' AS KODI,
			'test' AS KODKONFIGAMBJENTE,
			'test'AS magazina,
			'test' AS arkiva_path, 'test'AS ASVENDODHJEARTIKULLI,
			0 AS PESHABRUTOARTIKULLI,
			0 AS IDSHITJETRUPI,
			'test' AS CELKF, 'test'AS AFATIKOHOR,
			'test' AS PERSHKRIMNIVELI,
			'test' AS ADRESAPIKESHITJEFURNIZIMI,
			'test' AS klientiNgaShitjeKonv,
			'test' AS NRDOKREFERUAR,
			'test' AS KODKODIFIKIMI,
			'test' AS PERSHKRIMKODIFIKIMI,
			'test' AS KODKODIFIKIMI2,
			'test' AS NRPROJEKT, 
			'test' AS artFurnitoriKryesor, 
			'test' as EmerMbiemerPerdorues, 
			'test' AS KODIGRUP2, 'test' AS kodGrupDok1,
			'test' AS NdermQyteti,
			'test' as TVSHKODI,
			'test' as TVSHARTIKULLI, 'test' AS TARGAKSH, 'test' AS SHOFERIKSH, 'test' AS adresakf,
			0 AS CMIMIPATVSH,
			0 AS CMIMIPATVSHMEZBRITJE,
			0 AS CMIMBAZEBlerje,
			0 AS NivelTvshTrupi,
			0 as lloji,
			'test' QYTETIEMRI, 0 AS ZBRITJEVLERE,
			0 AS vleraLek,
			0 AS vleraEur, 0 AS PERQINDJEZBRITJE,
			'test' AS TOPMAGPERSHKRIM,
			'test' AS MagPershkTeke, 'test' AS ORIGJINEARTIKULLI, 'test' as NJESI1, 'test' as NJESI2, 0 AS LLOJZBRITJE, 'test' AS KODIDOGANORARTIKULLI, 
			0 AS koeficienti,  'test' AS EmerMbiemer2, 'test' AS EmerMbiemer3, 'test' AS TRUPSHENIME, 'test'AS TRUPSHENIME2, 'test' AS SFDL, 'test' AS CILDL, 
			'test' AS AXDL, 'test' AS SFDA, 'test' AS CILDA, 'test' AS AXDA, 'test' AS SFML,
			'test' AS CILML, 'test' AS AXML, 'test' AS SFMA, 'test' AS CILMA, 'test' AS AXMA,
			'test' AS DIST_INTERPUPILARE, CONVERT(datetime,'01/01/1999') AS DATELINDJAKF, CONVERT(datetime,'01/01/1999') AS DATEAKTIVIZIMI, 0 as cmimiMeTvsh,
			  
	'test' AS EMERTIMIKF,NRDOK=0, CONVERT(datetime,'01/01/1999') AS DTDOK ,KODARTIKULLI=0, 'test' AS PERSHKRIMARTIKULLI, 'test' AS ARTNJESIA, SASIA =0, GJENDJA=0,DIFERENCA=0, 'test' AS SHENIME,


					--PRC_RAP_HYRJEDALJEMAGAZINE--

					 IDKOKAMAGAZINA=0, 
		             0 as idhyrje,
		             CONVERT(datetime,'01/01/1999')  AS DTDOK, 
				     'test' AS MAGAZINIERI,
					 'test' AS PERSHKMAG,
					'test' AS pshmag, 
					'test' AS  PERSHKRIMKODMAG, 
					IDRENDITJES = 0,
					0 as MAGDESTINACION,
					'test' AS  PERSHKMAGDEST, 
					'test' AS  PERSHKRIMDESTMAG,
					'test' AS  PERSHKRIMKODMAGDEST,
					'test' AS KODKONFIGAMBJENTE,
					KODARTIKULLI =0 , 
					KODIFIKIMI1ARTIKULLI =0,
				    KODBARI = 0, 
				    KODNJESIA = 0, 
				    0 AS VLEFTA,
				   'test' AS PERSHKRIMKONFIGAMBJENTE, 
				   'test' AS PERSHKRIMKONFIGAMBJENTEENG,
				   'test' AS SHENIME,
				   'test' AS  EMERMBIEMERPERDORUES,
				   'test' AS  EmerMbiemerKrijuesi, 
				   'test' AS ALTERNATIVA, 
				   'test' AS NDERMARJEPERSHK, 
				   'test' AS NDERMARJEVEND, 
					NDERMARJENIPT = 0, 
				   'test' AS NDERMARJETEL,
				   'test' AS  shenime_dest,
				   'test' AS  shenime_mag,
				   'test' AS  adresa_dest,
				   'test' AS  adresa_mag,
				   'test' AS   SASIANJESI1,
				   'test' AS KODNJESIA1,
				    KODNJESIA2 =0,
				   'test' AS trupimagazina1,
				    NRDOKREFERUAR=0,
					KODKODIFIKIMI=0, 
					kodifikim2=0,
					'test' AS PERSHKRIMKODIFIKIMI,
					'test' AS  degaAdm,
					 NRLLOGARI =0,
					 NRSHASIE=0,
				CONVERT(datetime,'01/01/1999')  AS DTTRANSPORTI,
				     NRPROJEKTI=0,
					 'test' AS TARGA,
					 'test' AS SHOFERI,	
					0 as CMIMBAZE,
		
					0 as CMIMIMETVSH,
					'test' AS  Detajimi1, 
				   'test' AS Detajimi2,
			       'test' AS  pershkrim_kokamag,
				   'test' AS Adresa_km,

				   --prc_Rap_URDHERPUNE--
				   SasiAkt_rec = 0,
				   KODNJESIA =0,
				   sasia_aktuale =0,
				   sasia=0,
				   nr_porosie =0,
			CONVERT(datetime,'01/01/1999')  AS dt_fillimi,
				CONVERT(datetime,'01/01/1999')  AS dt_mbarimi,
				   IDARTIKULLI =0,


				   --PRC_RAP_FLETAKONTABEL--
				   'test' AS shenime,
				    nrdok = 0,
				CONVERT(datetime,'01/01/1999')  AS datadok,
					'test' AS titulli,
					'test' AS kursi,
					vleraDMB=0,
					vleraD=0,
					vleraKMB=0,
					vleraK=0,
					kodmonedha=0,
					nrllogarie=0,
					'test' AS emrillogari,

					--PRC_RAP_POROSI_VODAFONE--
				CONVERT(datetime,'01/01/1999')  AS dt_porosie,
					kodi = 0,
					'test' AS  pershkrimi,
					'test' AS mag,
					'test' AS sasia_porositur,
					'test' AS cmimi,
					 vlefta=0,
					 diferenca=0,

					 --prc_RAP_FORMULARRIPARIMI--
					 'test' AS AKSESOR,
					 'test' AS NRKONTAKTI,
					 'test' AS EMERKLIENTI,
					  IMEI =0,
					  nr_serial =0,
					  'test' AS AKSESORLOAN,
					  IDDETLOAN =0,
					  KODARTIKULLI1 =0,
					  imei2 =0,
					  kodloan =0,
					  IDKRIJUESI =0,
					  'test' AS krijuesi,
					  'test' AS LOAN,
					  'test' AS loan,
					  statusi=0,
					  imeiswap=0,
					  kodswap=0,
					CONVERT(datetime,'01/01/1999')  AS dt_zevendesimi,
					  DOREZUAR=0,

					  --PRC_RAP_URDHER_PAGESA--

					CONVERT(datetime,'01/01/1999')  AS DTDOKNG,
					   NRDOKNG =0,
					   'test' AS  LLOJDOKNG,
					   'test' AS EMRIBANKES,
					   'test' AS  NRLLOGBANKARE,
					   'test' AS NiptiKoka,
					   'test' AS EMRIPERFITUESIT,
					   'test' AS OBJEKTI,
					    SHUMA =0,
						KODPROJEKTI =0,
						nenLlogaria =0,
						llogEkonomike =0,
						KodProgrami =0,
						Kapitulli =0,
						'test' AS Grupi,
						NRPUNONJESVE =0,
						NRKUPONI =0,
						'test' AS Distrikti,
						'test' AS entitetiQeverisjes,
						kodInstitucioni =0,
						NDERMARJENIPT =0,
						'test' AS KONTABILISTI,
						'test' AS URDHERUESI,
						'test' AS NENPUNESTHESARI,

						--PRC_RAP_OFERTE_BLERJE_JAVORE
						SHOPCODE =0,
						'test' AS PRODUCT,
						QUANTITY =0,
					CONVERT(datetime,'01/01/1999')  AS DATE,

						--PRC_RAP_FORMATPRINTIMIVEPRIMEKF--
						NrDokKoka=0,
					CONVERT(datetime,'01/01/1999')  AS DtDokKoka,
						'test' AS Pershkrimi,
						'test' AS KahuNdryshimit,
						'test' AS LlogariKunderparti,
						 Ndryshimi =0,
						 'test' AS MONEDHAKOD,
						 VLEFTAMONBAZE = 0,
						 NrDokFaturesNeTrup =0,
						CONVERT(datetime,'01/01/1999')  AS NrDokFaturesNeTrup,

						 --PRC_RAP_RECETAOPTIKE--
						 IDKOKA =0,
						 IDTRUPIPUNIME=0,
						 'test' AS EmerKlienti ,
						 'test' AS NDERMARJEPERSHK, 
						 NRFAZA =0, 
						 'test' AS ADRESA, 
						 DIAFER =0, 
						 DILARG=0,
                          'test' AS [Artikulli KryesorMajte] ,
						 'test' AS ShenimeMajte , 
						 DiametriMajte=0, 
						 SfereMajte=0, 
						 CilinderMajte=0,
						 AksiMajte =0,
						 AdicioniMajte=0, 
						 KanaliMajte=0 ,
						 DegresioniMajte=0, 
						  'test' AS [Artikulli KryesorDjathte],
						 'test' AS  ShenimeDjathte ,
						 DiametriDjathte=0,
						 SfereDjathte=0 ,
						 CilinderDjathte=0,
						 AksiDjathte=0 ,
						 AdicioniDjathte=0,
						 KanaliDjathte =0,
						 DegresioniDjathte=0, 
						 IDARTIKULLISYRIMAJTE=0, 
						 IDARTIKULLISYRIDJATHTE =0, 
						 0 as ArtikullSyriMajte, 
						 0 as ArtikullSyriDjathte, 
						 NRDOK =0, 
						 DTDOK=0, 
						 LARTESIA=0, 	
					     REFERIMI=0, 
						 'test' AS Shenime,
						 0 AS GJATESIPLAN,
						 0 AS GJERESIPLAN,
						 0 AS sasiaktprod,
						 0 AS Kodi_rec,
						 'test' AS Pershkrmi_rec,
						 'test' AS shenimeKoka,
						 'test' AS adresaKF,
			      --PRC_RAP_MANDAT_ARKETIM_PAGESE--
				        0 AS NRDOKUMENTI ,
                        CONVERT(datetime,'01/01/1999')  AS DATEDOKUMENTI ,
                        'test' AS kodpershkrim ,
                        'test' AS EMERBANKA ,
                        'test' AS MONEDHAKOD ,
                        'test' AS PERSHKRIMDEGEADM ,
                        'test' AS PERSHKRIMIKOKA ,
                        0 AS VLERA ,
                        'test' AS LLOJIVEPRIMIT ,
                        0 AS NRSERIAL ,
                        0 AS NRFATURE ,
                        CONVERT(datetime,'01/01/1999') AS DTFATURE ,
                        'test' AS ADRESA ,
                        'test' AS SHOQERIA ,
                       'test' AS NDERMARJEPERSHK ,
                        0 AS  kodSubjekti ,
                        'test' AS emertimSubjekti ,
                       'test' AS  emertimikfKoka ,
                       'test' AS  emertimikf ,
                        'test' AS  Opsioni ,
                        'test' AS EMERMBIEMERPERDORUES ,
                        'test' AS FINANCIERI ,
                        'test' AS DHENESI_MARRESI ,
                        'test' AS ARKETARI ,
                        'test' AS PERSHKRIMITRUPI ,
                        0 AS VLERAPAGUAR ,
                        'test' AS IDTRUPI ,
                        'test' AS  PERSHKKOKASHITJE ,
                        'test' AS IDLLOGARI ,
                        'test' AS LLOGARIBANKAREKF,
						'test' AS SWIFT,
						0 AS IBANKF,
						'test' AS ADRESABANKA,
						--prc_RAP_FORMULARRIPARIMI--
						 'test' AS AKSESOR,
						 'test' AS NRKONTAKTI,
						 'test' AS EMERKLIENTI,
						 'test' AS IMEI,
						 1 as nr_serial,
                         CONVERT(datetime,'01/01/1999') as dt_fillimi,
						'test' AS PERSHKRIMI,
						 1 As KODARTIKULLI ,
						 'test' AS AKSESORLOAN,
						 1 AS IDDETLOAN,
						 1 as kodloan,
                         1 as imei2,
						 1 AS CMIMI,
						 1 AS IDKRIJUESI,
						 'test' AS krijuesi, 
						 'test' AS loan, 
						 'test' AS statusi,
						 1 as imeiswap,
						 1 as kodswap,
						 CONVERT(datetime,'01/01/1999') AS dt_zevendesimi,
						 'test' AS DOREZUAR,
					--PRC_RAP_HISTORIKPUNONJESI--
						 0 AS VLERAPARAM,
		 	             0 AS VLERA, 
			             CONVERT(datetime,'01/01/1999') AS DTAKTIVIZIMI, 
							0 AS EMER,
							0 AS MBIEMER ,
                      --PRC_RAP_DOK_Invetarizimi --
							NRDOK = 0,
							 CONVERT(datetime,'01/01/1999') AS DTDOK,
							 'test' as pershkmag, 
							 'test' as BARKOD, 
							 SASI=0,
		                  'test'as njesia  ,
		                  'test' as kodi,
						  'test' emertimi,
						  SERIAL=0,
				          0 as Kosto,
						  0 as cmimi,
						  'test' AS NENDEPARTAMENTI ,
                          'test' AS DETYRA,
                           0 as vtKomp ,
						   0 as Kodi_rec,
                           0 as svKomp ,
                           0 as dmKomp,
                           0 as ppKomp,
                           0 as psvKomp,
                           0 as pspKomp, 
                           0 as pfvKomp,  
                           0 as prKomp,
                           0 as PagesaTeTjera,
                           0 as ShumaPagesa,
                           0 as tpKomp,
                           0 as spKomp,
                           0 as nspKomp,
                           0 as telKomp, 
                           0 as NdalesaTeTjera,
                           0 as ShumaNdalesa,
                           0 as PagaNeto,
						   0 as nrPlan,
                           CONVERT(datetime,'01/01/1999') AS  dtFillimPlan,
      	                   CONVERT(datetime,'01/01/1999') AS DTREGJ,
		                   'test' as shenimeKoka,
						   CONVERT(datetime,'01/01/1999')as AFATIKOHOR ,
						   0 as KODARTIKULLIKRYESOR,
						  'test' as PERSHKRIMARTIKULLIKRYESOR,
						  0 as SASIAKTUALE,
						  0 as DIFERENCA,
						   'test' as EMERTIMIKF, 
						   'test' as shenimeTrupi,
							0 as KODARTIKULLI,
							 'test' as PERSHKRIMARTIKULLI ,
							 0  as SASIAREC, 
							 0 as SASIA,
							'test' as njesia,
							  'test' as TELKF,
							  0 as NIPTKF,
						  0 as nrporosie,
						    CONVERT(datetime,'01/01/1999') as dtPorosie,
							0 as SASIPERMASE,
							 0 as GJERESI,
							  0 as GJATESI,
							'test' as emerMbiemerPerdoruesi,
								'test' as adresaKF,
								 0 as NDERMARJENIPT
GO
IF OBJECT_ID(N'dbo.PRC_RAP_HYRJET_SIPAS_DYQANEVE') IS NOT NULL DROP PROCEDURE [dbo].[PRC_RAP_HYRJET_SIPAS_DYQANEVE];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE  PROCEDURE  [dbo].[PRC_RAP_HYRJET_SIPAS_DYQANEVE]
(
	@filterDtDok VARCHAR(255),
	@idPerdoruesi VARCHAR(20),
	@IdNdermarje VARCHAR(20)
)
AS
BEGIN

	DECLARE @SQTQUERY VARCHAR(max)
	DECLARE @filterperdoruesi varchar(255)

	if exists (select top 1 1 from T_ROLPERDORUES
			 JOIN T_ROLI ON T_ROLI.IDROLI = T_ROLPERDORUES.IDROLI
			 where (KODIROLI = 'RSU' OR KODIROLI LIKE 'DA_%') and T_ROLPERDORUES.idPERdorues = @idPerdoruesi
			 ) 
		  set @filterperdoruesi = ' 1=1'
	else 
		  set @filterperdoruesi = ' T_KOKAMAGAZINA.IDPERDORUESI = '+@idPerdoruesi

	SET @SQTQUERY = '

	SELECT IDKOKAMAGAZINA, NRDOK, NRSERIAL, DTDOK, IDARTIKULLI, KODARTIKULLI, IDNJESIADM, KODI, SUM(SASIA) SASIA, CMIMI, SUM (VLEFTAPATVSH) VLEFTAPATVSH, PERDORUESUSERNAME, IDNDERM, NDERMARJEKODI
	FROM (
		select	T_KOKAMAGAZINA.IDKOKAMAGAZINA, T_KOKAMAGAZINA.NRDOK, T_KOKASHITJE.NRSERIAL, T_KOKAMAGAZINA.DTDOK, T_ARTIKULLI.IDARTIKULLI, T_ARTIKULLI.KODARTIKULLI, 
				T_NJESIADMINISTRATIVE.IDNJESIADM, T_NJESIADMINISTRATIVE.KODI, T_TRUPIMAGAZINA.SASIA, T_TRUPIMAGAZINA.CMIMI, 
				T_TRUPISHITJE.CMIMI * T_TRUPIMAGAZINA.SASIA VLEFTAPATVSH, T_PERDORUESI.PERDORUESUSERNAME, T_KOKAMAGAZINA.IDNDERM, T_NDERMARJE.NDERMARJEKODI
		FROM	T_KOKAMAGAZINA  
				inner join T_TRUPIMAGAZINA on [T_KOKAMAGAZINA].IDKOKAMAGAZINA=T_TRUPIMAGAZINA.IDKOKAMAGAZINA
				inner join T_ARTIKULLI on T_ARTIKULLI.IDARTIKULLI=T_TRUPIMAGAZINA.IDARTIKULL
				inner join T_NIVELREGJISTRIMI on [T_KOKAMAGAZINA].IDNIVEL=T_NIVELREGJISTRIMI.IDNIVEL
				INNER JOIN T_PERDORUESI ON T_PERDORUESI.IDPERDORUES = T_KOKAMAGAZINA.IDPERDORUESI
				inner join T_NJESIADMINISTRATIVE on T_NJESIADMINISTRATIVE.IDNJESIADM=T_TRUPIMAGAZINA.IDMAG
				inner join T_KONFIGAMBJENTE on T_KONFIGAMBJENTE.IDKONFIGAMBJENTE = T_KOKAMAGAZINA.IDKONFIGAMBJENTE
				inner join T_TRUPISHITJE on T_TRUPIMAGAZINA.IDTRUPIKONVERTIMFSH =T_TRUPISHITJE.IDSHITJETRUPI
				inner join T_KOKASHITJE on T_TRUPISHITJE.IDSHITJEKOKA = T_KOKASHITJE.IDSHITJEKOKA
				inner join T_NDERMARJE on T_KOKAMAGAZINA.IDNDERM = T_NDERMARJE.IDNDERMARJE
		where	KODKONFIGAMBJENTE = (''FHK'') 
				and T_KOKAMAGAZINA.IDSTATUSDOK = 1 
				and T_KOKAMAGAZINA.IDNDERM = '+@IdNdermarje+' 
				and '+@filterperdoruesi+'
				AND '+@filterDtDok+' 1=1
		) AS A
	GROUP BY IDKOKAMAGAZINA, NRDOK, NRSERIAL, DTDOK, IDARTIKULLI, KODARTIKULLI, IDNJESIADM, KODI, CMIMI, PERDORUESUSERNAME, IDNDERM, NDERMARJEKODI
	ORDER BY DTDOK, NRDOK, KODARTIKULLI, KODI
	'
	PRINT(@SQTQUERY)
	EXEC (@SQTQUERY)
END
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
IF OBJECT_ID(N'dbo.PRC_RAP_KONTROLLIPOROSIVE') IS NOT NULL DROP PROCEDURE [dbo].[PRC_RAP_KONTROLLIPOROSIVE];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROCEDURE [dbo].[PRC_RAP_KONTROLLIPOROSIVE] 
(
    @filterKartela           VARCHAR(255),
    @IdNdermarje             VARCHAR(20),
    @filterkodifikimartP     VARCHAR(255),
    @filterDtDok             VARCHAR(255),
    @filterDtDok2            VARCHAR(255),
    @filterKompania          VARCHAR(500)
)
AS
BEGIN
	SET QUOTED_IDENTIFIER OFF
	DECLARE @VITIWINLINE VARCHAR(20)
	DECLARE @SQTQUERY VARCHAR(8000)
	DECLARE @SQTQUERY1 VARCHAR(8000)
	DECLARE @SQTQUERY2 VARCHAR(8000)
	DECLARE @SQTQUERY3 VARCHAR(8000)
	DECLARE @SQTQUERY4 VARCHAR(8000)
	DECLARE @STRFILTER VARCHAR(8000)
	DECLARE @filterNdermarrje VARCHAR(2000)
	DECLARE @kodifikim1 VARCHAR(2000)
	DECLARE @norows INT
	
	SET @VITIWINLINE = (YEAR(GETDATE()) - 1900) * 12
	
	IF (@filterKompania = '')
	    SET @filterNdermarrje = ' T_NDERMARJE.IDNDERMARJE in(select T_NDERMARJE.IDNDERMARJE from T_NDERMARJE where IDPRINDI='+@IdNdermarje+'' + ')  and'
	        + ''
	ELSE
	BEGIN
	    SET @filterNdermarrje = @filterKompania;
	END
	
	IF (@filterkodifikimartP = '')
	    SET @kodifikim1 = ''
	ELSE
	BEGIN
	    SET @norows = (
	            SELECT COUNT(*)
	            FROM   T_KODIFIKIMARTIKULLI
	            WHERE  T_KODIFIKIMARTIKULLI.KODKODIFIKIMI = @filterkodifikimartP
	                   AND T_KODIFIKIMARTIKULLI.IDNDERMARJE = @idndermarje
	                   AND LLOJKODIFIKIMI = 1
	                   AND IDKODIFIKIMI  IN (SELECT IDPRINDI
	                                         FROM   T_KODIFIKIMARTIKULLI)
	        )
	    IF (@norows = 0)
	    BEGIN
	        SET @kodifikim1 = 
	            ' T_ARTIKULLI.KODIFIKIMI1ARTIKULLI IN ( SELECT T_KODIFIKIMARTIKULLI.IDKODIFIKIMI 
														FROM T_KODIFIKIMARTIKULLI
														WHERE T_KODIFIKIMARTIKULLI.KODKODIFIKIMI=''' + @filterkodifikimartP + 
																	''' and T_KODIFIKIMARTIKULLI.IDNDERMARJE=' + @idndermarje + 
																	'  and T_KODIFIKIMARTIKULLI.LLOJKODIFIKIMI = 1 and 1=1 ) AND '
	    END
	    ELSE
	    BEGIN
	        SET @kodifikim1 = 
	            ' T_ARTIKULLI.KODIFIKIMI1ARTIKULLI IN (
														   (select * from dbo.getLeafs(''' + @filterkodifikimartP + ''', ' + @idndermarje
																	+ ', 1) ) )  AND '
	    END
	END 
	SET @STRFILTER = ' AND 1 = 1 AND ' + @filterDtDok + @kodifikim1 + @filterNdermarrje + @filterKartela + ' 1=1'
	SET @SQTQUERY = ' SELECT  POROSI.KODARTIKULLI ,
        PERSHKRIMARTIKULLI ,
        NENKATEGORIA ,
        KATEGORIA ,
        IDNDERMARJE ,
        POROSI
		
        --, ( ISNULL(GJENDJA, 0) + ISNULL(SASIDALJEPLOTE, 0)
        --  + ISNULL(SASIA_PR_APROVUAR_DERISOT, 0)
        --  - ISNULL(SASIA_PR_PROCESUAR_SOT, 0) ) - ISNULL(SASIA_PR_APROVUAR, 0)
        --- ISNULL(SASIA_PR_NEAPROVIM, 0) - ISNULL(SASIPROCSOT, 0) AS GjendjaVodafone       
FROM    ( SELECT    KODARTIKULLI ,
                    PERSHKRIMARTIKULLI ,
                    NENKATEGORIA ,
                    KATEGORIA ,
                    IDNDERMARJE ,
                    SUM(SASIA) AS POROSI
          FROM      ( SELECT    KODARTIKULLI ,
                                PERSHKRIMARTIKULLI ,
                                NENKATEGORIA.PERSHKRIMKODIFIKIMI AS NENKATEGORIA ,
                                KATEGORIA.PERSHKRIMKODIFIKIMI AS KATEGORIA ,
                                T_ARTIKULLI.IDNDERMARJE ,
                                T_TRUPISHITJE.SASIA
                      FROM      T_ARTIKULLI
                                INNER JOIN T_NDERMARJE AS ndermTransferim ON ndermTransferim.IDNDERMARJE = T_ARTIKULLI.IDNDERMARJE
                                INNER JOIN T_KOKASHITJE ON T_KOKASHITJE.IDNDERM = ndermTransferim.IDNDERMARJE
                                INNER JOIN T_TRUPISHITJE ON T_TRUPISHITJE.IDSHITJEKOKA = T_KOKASHITJE.IDSHITJEKOKA
                                                            AND T_TRUPISHITJE.IDKODI = T_ARTIKULLI.IDARTIKULLI-- t_trupishitje.KODI = T_ARTIKULLI.KODARTIKULLI
                                INNER JOIN T_NIVELREGJISTRIMI ON T_NIVELREGJISTRIMI.IDNDERMARRJE = ndermTransferim.IDNDERMARJE
                                                              AND T_NIVELREGJISTRIMI.IDNIVEL = T_KOKASHITJE.IDNIVEL
                                INNER JOIN T_KODIFIKIMARTIKULLI ON T_KODIFIKIMARTIKULLI.IDKODIFIKIMI = T_ARTIKULLI.KODIFIKIMI1ARTIKULLI
                                LEFT JOIN T_KOKASHITJE AS kokaShitjeTransferuar ON T_KOKASHITJE.IDTRANSFERIMI = kokaShitjeTransferuar.IDSHITJEKOKA
                                INNER JOIN T_NDERMARJE ON kokaShitjeTransferuar.IDNDERM = T_NDERMARJE.IDNDERMARJE
                                LEFT JOIN T_KODIFIKIMARTIKULLI AS NENKATEGORIA ON NENKATEGORIA.KODKODIFIKIMI = T_KODIFIKIMARTIKULLI.KODKODIFIKIMI
                                                              AND NENKATEGORIA.IDNDERMARJE = ndermTransferim.IDNDERMARJE
                                LEFT JOIN T_KODIFIKIMARTIKULLI AS KATEGORIA ON NENKATEGORIA.IDPRINDI = KATEGORIA.IDKODIFIKIMI
                                                              AND NENKATEGORIA.IDNDERMARJE = KATEGORIA.IDNDERMARJE
                      WHERE     T_KOKASHITJE.IDSTATUSDOK = 1
                                AND ndermTransferim.IDSTATUSDOK = 1
                                AND T_ARTIKULLI.IDSTATUSDOK = 1
                                AND T_KODIFIKIMARTIKULLI.IDSTATUSDOK = 1
                                AND T_NIVELREGJISTRIMI.KODI = ''OSH''
                                AND kokaShitjeTransferuar.IDSTATUSDOK = 1
                                ' + @STRFILTER +  '
                   EXCEPT
                       SELECT    KODARTIKULLI ,
                                PERSHKRIMARTIKULLI ,
                                NENKATEGORIA.PERSHKRIMKODIFIKIMI AS NENKATEGORIA ,
                                KATEGORIA.PERSHKRIMKODIFIKIMI AS KATEGORIA ,
                                T_ARTIKULLI.IDNDERMARJE ,
                                T_TRUPISHITJE.SASIA
                      FROM      T_ARTIKULLI
                                INNER JOIN T_NDERMARJE AS ndermTransferim ON ndermTransferim.IDNDERMARJE = T_ARTIKULLI.IDNDERMARJE
                                INNER JOIN T_KOKASHITJE ON T_KOKASHITJE.IDNDERM = ndermTransferim.IDNDERMARJE
                                INNER JOIN T_TRUPISHITJE ON T_TRUPISHITJE.IDSHITJEKOKA = T_KOKASHITJE.IDSHITJEKOKA
                                                            AND T_TRUPISHITJE.IDKODI = T_ARTIKULLI.IDARTIKULLI-- t_trupishitje.KODI = T_ARTIKULLI.KODARTIKULLI
                                INNER JOIN T_NIVELREGJISTRIMI ON T_NIVELREGJISTRIMI.IDNDERMARRJE = ndermTransferim.IDNDERMARJE
                                                              AND T_NIVELREGJISTRIMI.IDNIVEL = T_KOKASHITJE.IDNIVEL
                                INNER JOIN T_KODIFIKIMARTIKULLI ON T_KODIFIKIMARTIKULLI.IDKODIFIKIMI = T_ARTIKULLI.KODIFIKIMI1ARTIKULLI
                                LEFT JOIN T_KOKASHITJE AS kokaShitjeTransferuar ON T_KOKASHITJE.IDTRANSFERIMI = kokaShitjeTransferuar.IDSHITJEKOKA
                                INNER JOIN T_NDERMARJE ON kokaShitjeTransferuar.IDNDERM = T_NDERMARJE.IDNDERMARJE
                                LEFT JOIN T_KODIFIKIMARTIKULLI AS NENKATEGORIA ON NENKATEGORIA.KODKODIFIKIMI = T_KODIFIKIMARTIKULLI.KODKODIFIKIMI
                                                              AND NENKATEGORIA.IDNDERMARJE = ndermTransferim.IDNDERMARJE
                                LEFT JOIN T_KODIFIKIMARTIKULLI AS KATEGORIA ON NENKATEGORIA.IDPRINDI = KATEGORIA.IDKODIFIKIMI
                                                              AND NENKATEGORIA.IDNDERMARJE = KATEGORIA.IDNDERMARJE
                                LEFT JOIN T_KONVERTIMI ON T_KONVERTIMI.IDDOKKONVERTUAR = T_KOKASHITJE.IDSHITJEKOKA
                                                          AND T_KONVERTIMI.IDKONFIGAMBJENTEKONVERTUAR = T_KOKASHITJE.IDKONFIGAMBJENTE
                                INNER JOIN T_KOKASHITJE shitjaTransferuar ON T_KONVERTIMI.IDDOKPASKONVERTIMI = shitjaTransferuar.IDSHITJEKOKA
                                                              AND T_KONVERTIMI.IDKONFIGAMBJENTEPASKONVERTIMI = shitjaTransferuar.IDKONFIGAMBJENTE
                      WHERE     T_KOKASHITJE.IDSTATUSDOK = 1
                                AND ndermTransferim.IDSTATUSDOK = 1
                                AND T_ARTIKULLI.IDSTATUSDOK = 1
                                AND T_KODIFIKIMARTIKULLI.IDSTATUSDOK = 1
                                AND T_NIVELREGJISTRIMI.KODI = ''OSH''
                                AND shitjaTransferuar.STATUSTRANSFERIMI <> 0
                                AND kokaShitjeTransferuar.IDSTATUSDOK = 1
                                ' + @STRFILTER +  '
                    ) AS porosite
          GROUP BY  porosite.KODARTIKULLI ,
                    PERSHKRIMARTIKULLI ,
                    NENKATEGORIA ,
                    KATEGORIA ,
                    IDNDERMARJE
        ) AS POROSI ' 
 --SET @SQTQUERY1 = '  LEFT OUTER JOIN ( SELECT    KODARTIKULLI ,
 --                                   ISNULL(SUM(SASIAHYRJE), 0)
 --                                   - ISNULL(SUM(SASIADALJE), 0) AS GJENDJA
 --                         FROM      ( SELECT    ARTIKUJ.ARTNR AS KODARTIKULLI ,
 --                                               CASE WHEN MAGAZINATRUPI.SHENJA = 1
 --                                                    THEN ISNULL(MAGAZINATRUPI.SASIA,
 --                                                             0)
 --                                                    ELSE 0
 --                                               END AS SASIAHYRJE ,
 --                                               CASE WHEN MAGAZINATRUPI.SHENJA = -1
 --                                                    THEN ISNULL(MAGAZINATRUPI.SASIA,
 --                                                             0)
 --                                                    ELSE 0
 --                                               END AS SASIADALJE
 --                                     FROM      [IMB123\WINLINEKART].[Alpha_Market].[dbo].[tbl_MagazinatKoka]
 --                                               AS MAGAZINAKOKA
 --                                               INNER JOIN [IMB123\WINLINEKART].[Alpha_Market].[dbo].[tbl_MagazinatTrupi]
 --                                               AS MAGAZINATRUPI ON MAGAZINAKOKA.MAGID = MAGAZINATRUPI.MAGID
 --                                               INNER JOIN [IMB123\WINLINEKART].[Alpha_Market].[dbo].[tbl_Artikuj]
 --                                               AS ARTIKUJ ON ARTIKUJ.ARTID = MAGAZINATRUPI.ARTID
 --                                     WHERE     MAGAZINATRUPI.SHENJA IN ( 1,
 --                                                             -1 )
 --                                               AND MAGAZINAKOKA.DRAFT = 0
 --                                               AND MAGAZINAKOKA.MAGDATE <= CONVERT(DATETIME, ''' + @filterDtDok2 + ''', 103)
 --                                   ) AS BERTHAMA1
 --                         GROUP BY  KODARTIKULLI
 --                       ) AS GJENDJE ON POROSI.KODARTIKULLI = GJENDJE.KODARTIKULLI '
--SET @SQTQUERY2 = '                       
--        LEFT OUTER JOIN ( SELECT    ART_PR ,
--                                    ISNULL(SUM(SASIA_PR_APROVUAR), 0) AS SASIA_PR_APROVUAR
--                          FROM      ( SELECT    T026.c003 AS ART_PR ,
--                                                T026.c005 AS SASIA_PR_APROVUAR
--                                      FROM      [IMB123\WINLINE].[CWLDATAVOD].[dbo].[t025]
--                                                AS T025
--                                                INNER JOIN [IMB123\WINLINE].[CWLDATAVOD].[dbo].[t185]
--                                                AS T185 ON T185.c001 = T025.c000
--                                                           AND T025.mesocomp = T185.mesocomp
--                                                           AND T025.mesoyear = T185.mesoyear
--                                                INNER JOIN [IMB123\WINLINE].[CWLDATAVOD].[dbo].[t170]
--                                                AS T170 ON t170.c001 = t185.c002
--                                                           AND T170.mesocomp = T185.mesocomp
--                                                           AND T170.mesoyear = T185.mesoyear
--                                                INNER JOIN [IMB123\WINLINE].[CWLDATAVOD].[dbo].[t026]
--                                                AS T026 ON T025.c000 = T026.c044
--                                                           + ''-'' + T026.c045
--                                                INNER JOIN [IMB123\WINLINE].[CWLDATAVOD].[dbo].[WINLineKARTA_Transfer]
--                                                AS WK_TRANSFER ON T025.mesocomp = WK_TRANSFER.mesocomp
--                                                              AND T025.mesoyear = WK_TRANSFER.mesoyear
--                                                              AND T025.c000 = WK_TRANSFER.c000
--                                      WHERE     T025.mesocomp = ''VF08''
--                                                AND T025.mesoyear = ''' + @VITIWINLINE + '''
--                                                AND ( T025.c023 = ''*''
--                                                      AND T025.c024 = ''M''
--                                                      AND T025.c025 = ''N''
--                                                      AND T025.c026 = ''S''
--                                                    )
--                                                AND T170.c004 = 1
--                                                AND T170.c017 IN (
--                                                SELECT DISTINCT
--                                                        c001
--                                                FROM    [IMB123\WINLINE].[CWLDATAVOD].[dbo].[t171]
--                                                WHERE   mesocomp = ''VF08''
--                                                        AND ( c001 = 10405
--                                                              OR c001 = 10403
--                                                              OR c001 = 10584
--                                                              OR c001 = 10724
--                                                              OR c001 = 10974
--                                                              OR c001 = 10973
--                                                              OR c001 = 10977
--                                                            ) )
--                                                AND Procesuar <> 1
--                                                AND T025.c027 <= CONVERT(DATETIME, ''' + @filterDtDok2 + ''', 103)
--                                    ) AS BERTHAMA2
--                          GROUP BY  ART_PR
--                        ) AS PR_APROVUAR ON POROSI.KODARTIKULLI = PR_APROVUAR.ART_PR
--        LEFT OUTER JOIN ( SELECT    ART_PR ,
--                                    ISNULL(SUM(SASIA_PR_NEAPROVIM), 0) AS SASIA_PR_NEAPROVIM
--                          FROM      ( SELECT    T026.c003 AS ART_PR ,
--                                                T026.c005 AS SASIA_PR_NEAPROVIM
--                                      FROM      [IMB123\WINLINE].[CWLDATAVOD].[dbo].[t025]
--                                                AS T025
--                                                INNER JOIN [IMB123\WINLINE].[CWLDATAVOD].[dbo].[t185]
--                                                AS T185 ON T185.c001 = T025.c000
--                                                           AND T025.mesocomp = T185.mesocomp
--                                                           AND T025.mesoyear = T185.mesoyear
--                                                INNER JOIN [IMB123\WINLINE].[CWLDATAVOD].[dbo].[t170]
--                                                AS T170 ON t170.c001 = t185.c002
--                                                           AND T170.mesocomp = T185.mesocomp
--                                                           AND T170.mesoyear = T185.mesoyear
--                                                INNER JOIN [IMB123\WINLINE].[CWLDATAVOD].[dbo].[t026]
--                                                AS T026 ON T025.c000 = T026.c044
--                                                           + ''-'' + T026.c045
--                                                INNER JOIN [IMB123\WINLINE].[CWLDATAVOD].[dbo].TBL_PR_LLOJ_DOK
--                                                AS PR_LLOJ_DOK ON PR_LLOJ_DOK.LLOJ_DOK = T025.c035
--                                      WHERE     T025.mesocomp = ''VF08''
--                                                AND T025.mesoyear = ''' + @VITIWINLINE + '''
--                                                AND ( T025.c023 = ''M''
--                                                      AND T025.c024 = ''M''
--                                                      AND T025.c025 = ''N''
--                                                      AND T025.c026 = ''S''
--                                                    )
--                                                AND ISNULL(T170.c004, 1) = 1
--                                                AND ISNULL(CONVERT(VARCHAR, T170.c020),
--                                                           ''A'') <> ''Disapproved''
--                                                AND T025.c027 > ''12/22/2013''
--                                                AND T025.c027 <= CONVERT(DATETIME, ''' + @filterDtDok2 + ''', 103)
--                                    ) AS BERTHAMA3
--                          GROUP BY  ART_PR
--                        ) AS PR_NE_APROVIM ON POROSI.KODARTIKULLI = PR_NE_APROVIM.ART_PR '
--SET @SQTQUERY3 = '                       
--        LEFT OUTER JOIN ( SELECT    SASIA AS SASIPROCSOT ,
--                                    ARTNR
--                          FROM      ( SELECT    ISNULL(SUM(SASIA), 0) AS SASIA ,
--                                                ARTNR
--                                      FROM      [IMB123\WINLINEKART].[Alpha_Market].[dbo].[tbl_MagazinatKoka]
--                                                AS MAGKOKA
--                                                INNER JOIN [IMB123\WINLINEKART].[Alpha_Market].[dbo].[tbl_MagazinatTrupi]
--                                                AS MAGTRUPI ON MAGKOKA.MAGID = MAGTRUPI.MAGID
--                                                INNER JOIN [IMB123\WINLINEKART].[Alpha_Market].[dbo].[tbl_Artikuj]
--                                                AS ART ON MAGTRUPI.ARTID = ART.ARTID
--                                                INNER JOIN [IMB123\WINLINEKART].[Alpha_Market].[dbo].[tbl_Njesite]
--                                                AS NJESI ON NJESI.NJESIID = MAGNJEID
--                                                LEFT OUTER JOIN [IMB123\WINLINEKART].[Alpha_Market].[dbo].[tbl_Shitje]
--                                                AS SHITJE ON SHITJE.SHITJEID = MAGKOKA.MAGSHITJEBLERJEID
--                                      WHERE     MAGNJEID = ARTMAG
--                                                AND MAGKOKA.DRAFT <> 1
--                                                AND MAGKOKA.MAGDATE = CONVERT(DATETIME,  ''' + @filterDtDok2 + ''', 103)
--                                                AND ISNULL(SHITJE.PR, 0) <> 1
--                                                AND SHENJA = -1
--                                      GROUP BY  MAGTRUPI.ARTID ,
--                                                ARTNR ,
--                                                MAGNJEID ,
--                                                NJESIKOD ,
--                                                GRUPID ,
--                                                ARTLLOJI ,
--                                                SHENJA
--                                    ) AS BERTHAMA3
--                        ) AS SASIAPROCESUARSOT ON SASIAPROCESUARSOT.ARTNR = POROSI.KODARTIKULLI
--        LEFT OUTER JOIN ( SELECT    SASIA AS SASIDALJEPLOTE ,
--                                    ARTNR
--                          FROM      ( SELECT    SUM(SASIA) AS SASIA ,
--                                                MAGTRUPI.ARTID ,
--                                                ARTNR ,
--                                                MAGNJEID ,
--                                                NJESIKOD ,
--                                                ART.GRUPID ,
--                                                ART.ARTLLOJI ,
--                                                SHENJA
--                                      FROM      [IMB123\WINLINEKART].[Alpha_Market].[dbo].[tbl_MagazinatKoka]
--                                                AS MAGKOKA
--                                                INNER JOIN [IMB123\WINLINEKART].[Alpha_Market].[dbo].[tbl_MagazinatTrupi]
--                                                AS MAGTRUPI ON MAGKOKA.MAGID = MAGTRUPI.MAGID
--                                                INNER JOIN [IMB123\WINLINEKART].[Alpha_Market].[dbo].[tbl_Artikuj]
--                                                AS ART ON MAGTRUPI.ARTID = ART.ARTID
--                                                INNER JOIN [IMB123\WINLINEKART].[Alpha_Market].[dbo].[tbl_Njesite]
--                                                AS NJESI ON NJESI.NJESIID = MAGNJEID
--                                                LEFT OUTER JOIN [IMB123\WINLINEKART].[Alpha_Market].[dbo].[tbl_Shitje]
--                                                AS SHITJE ON SHITJE.SHITJEID = MAGKOKA.MAGSHITJEBLERJEID
--                                      WHERE     MAGNJEID = ARTMAG
--                                                AND MAGKOKA.DRAFT <> 1
--                                                AND MAGKOKA.MAGDATE = CONVERT(DATETIME,  ''' + @filterDtDok2 + ''', 103)
--                                                AND SHENJA = -1
--                                      GROUP BY  MAGTRUPI.ARTID ,
--                                                ARTNR ,
--                                                MAGNJEID ,
--                                                NJESIKOD ,
--                                                GRUPID ,
--                                                ARTLLOJI ,
--                                                SHENJA
--                                    ) AS BERTHAMA4
--                        ) AS DALJAPLOTE ON DALJAPLOTE.ARTNR = POROSI.KODARTIKULLI '
--SET @SQTQUERY4 = '
--        LEFT OUTER JOIN ( SELECT    c003 AS ARTNR ,
--                                    SUM(c005) AS SASIA_PR_APROVUAR_DERISOT
--                          FROM      ( SELECT    T026.c003 ,
--                                                T026.c005
--                                      FROM      [IMB123\WINLINE].[CWLDATAVOD].[dbo].[t025]
--                                                AS T025
--                                                INNER JOIN [IMB123\WINLINE].[CWLDATAVOD].[dbo].[t185]
--                                                AS T185 ON T185.c001 = T025.c000
--                                                           AND T025.mesocomp = T185.mesocomp
--                                                           AND T025.mesoyear = T185.mesoyear
--                                                INNER JOIN [IMB123\WINLINE].[CWLDATAVOD].[dbo].[t170]
--                                                AS T170 ON t170.c001 = t185.c002
--                                                           AND T170.mesocomp = T185.mesocomp
--                                                           AND T170.mesoyear = T185.mesoyear
--                                                INNER JOIN [IMB123\WINLINE].[CWLDATAVOD].[dbo].[t026]
--                                                AS T026 ON T025.c000 = T026.c044
--                                                           + ''-'' + T026.c045
--                                                INNER JOIN [IMB123\WINLINE].[CWLDATAVOD].[dbo].[WINLineKARTA_Transfer]
--                                                AS WK_TRANSFER ON T025.mesocomp = WK_TRANSFER.mesocomp
--                                                              AND T025.mesoyear = WK_TRANSFER.mesoyear
--                                                              AND T025.c000 = WK_TRANSFER.c000
--                                      WHERE     T025.mesocomp = ''VF08''
--                                                AND T025.mesoyear = ''' + @VITIWINLINE + '''
--                                                AND ( T025.c023 = ''*''
--                                                      AND T025.c024 = ''M''
--                                                      AND T025.c025 = ''N''
--                                                      AND T025.c026 = ''S''
--                                                    )
--                                                AND T170.c004 = 1
--                                                AND T170.c017 IN (
--                                                SELECT DISTINCT
--                                                        c001
--                                                FROM    [IMB123\WINLINE].[CWLDATAVOD].[dbo].[t171]
--                                                WHERE   mesocomp = ''VF08''
--                                                        AND ( c001 = 10405
--                                                              OR c001 = 10403
--                                                              OR c001 = 10584
--                                                              OR c001 = 10724
--                                                              OR c001 = 10974
--                                                              OR c001 = 10973
--                                                              OR c001 = 10977
--                                                            ) )
--                                                AND Procesuar <> 1
--                                                AND T025.c027 < CONVERT(DATETIME,  ''' + @filterDtDok2 + ''', 103)
--                                    ) AS BERTHAMA5
--                          GROUP BY  c003
--                        ) AS PRAPROVUARDERISOT ON PRAPROVUARDERISOT.ARTNR = POROSI.KODARTIKULLI
--        LEFT OUTER JOIN ( SELECT    c003 AS ARTNR ,
--                                    SUM(c005) AS SASIA_PR_PROCESUAR_SOT
--                          FROM      ( SELECT    T026.c003 ,
--                                                T026.c005
--                                      FROM      [IMB123\WINLINE].[CWLDATAVOD].[dbo].[t025]
--                                                AS T025
--                                                INNER JOIN [IMB123\WINLINE].[CWLDATAVOD].[dbo].[t185]
--                                                AS T185 ON T185.c001 = T025.c000
--                                                           AND T025.mesocomp = T185.mesocomp
--                                                           AND T025.mesoyear = T185.mesoyear
--                                                INNER JOIN [IMB123\WINLINE].[CWLDATAVOD].[dbo].[t170]
--                                                AS T170 ON t170.c001 = t185.c002
--                                                           AND T170.mesocomp = T185.mesocomp
--                                                           AND T170.mesoyear = T185.mesoyear
--                                                INNER JOIN [IMB123\WINLINE].[CWLDATAVOD].[dbo].[t026]
--                                                AS T026 ON T025.c000 = T026.c044
--                                                           + ''-'' + T026.c045
--                                                INNER JOIN [IMB123\WINLINE].[CWLDATAVOD].[dbo].[WINLineKARTA_Transfer]
--                                                AS WK_TRANSFER ON T025.mesocomp = WK_TRANSFER.mesocomp
--                                                              AND T025.mesoyear = WK_TRANSFER.mesoyear
--                                                              AND T025.c000 = WK_TRANSFER.c000
--                                      WHERE     T025.mesocomp = ''VF08''
--                                                AND T025.mesoyear = ''' + @VITIWINLINE + '''
--                                                AND ( T025.c023 = ''*''
--                                                      AND T025.c024 = ''M''
--                                                      AND T025.c025 = ''N''
--                                                      AND T025.c026 = ''S''
--                                                    )
--                                                AND T170.c004 = 1
--                                                AND T170.c017 IN (
--                                                SELECT DISTINCT
--                                                        c001
--                                                FROM    [IMB123\WINLINE].[CWLDATAVOD].[dbo].[t171]
--                                                WHERE   mesocomp = ''VF08''
--                                                        AND ( c001 = 10405
--                                                              OR c001 = 10403
--                                                              OR c001 = 10584
--                                                              OR c001 = 10724
--                                                              OR c001 = 10974
--                                                              OR c001 = 10973
--                                                              OR c001 = 10977
--                                                            ) )
--                                                AND Procesuar <> 0
--                                                AND WK_TRANSFER.DataDok = CONVERT(DATETIME,  ''' + @filterDtDok2 + ''', 103)
--                                    ) AS BERTHAMA6
--                          GROUP BY  c003
--                        ) AS PRPROCESUARSOT ON PRPROCESUARSOT.ARTNR = POROSI.KODARTIKULLI'

END
PRINT (@SQTQUERY)
--PRINT(@SQTQUERY1)
--PRINT(@SQTQUERY2)
--PRINT(@SQTQUERY3)
--PRINT (@SQTQUERY4)
EXEC (@SQTQUERY)-- + @SQTQUERY1 + @SQTQUERY2 + @SQTQUERY3 + @SQTQUERY4)
GO
IF OBJECT_ID(N'dbo.PRC_RAP_LISTECMIMEBLERJE') IS NOT NULL DROP PROCEDURE [dbo].[PRC_RAP_LISTECMIMEBLERJE];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROCEDURE [dbo].[PRC_RAP_LISTECMIMEBLERJE] 

(
	@filterDtDokCmimArtikulli VARCHAR(max),
	@filterDtDok1 VARCHAR(max),
	@filterKartela VARCHAR(max),
	@filterkodifikimartP VARCHAR(max),
	@filterkodifikimartD VARCHAR(max),
	@filterMonedha VARCHAR(max),
	@filterNivelCmimi VARCHAR(max),
	@idndermarje VARCHAR(max),
	@filterArtMeCmim VARCHAR(max),
	@filterpershkrimArt VARCHAR(max),
	@filterFurnitorArt VARCHAR(max),
	@filterCmimMePaTVSH VARCHAR(max),
	@filterCmimeArtikulli VARCHAR(max)
)
AS
SET QUOTED_IDENTIFIER off

declare @STRFUSHAT varchar(2000)
declare @SQTQUERY varchar(MAX)
declare @STRFILTER VARCHAR(MAX)
declare @kodifikim1 varchar(2000)
declare @kodifikim2 varchar(2000)
declare @ArtCmim varchar(2000)
declare @norows int
DECLARE @furnitorKryesorArtikull varchar(2000)

IF(@filterArtMeCmim = '2')
SET @ArtCmim = '  T_NIVELCMIMI.IDNIVELCMIMI is not null and T_CMIMARTIKULLI.CMIMI!=0  AND T_NIVELCMIMI.IDSTATUSDOK = 1 AND   T_NIVELCMIMI.LLOJINIVELCMIMI=1 AND T_NIVELCMIMI.IDNDERMARJE = ' + @idndermarje + '  and '
ELSE 
SET @ArtCmim = '  '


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

IF (@filterFurnitorArt = '')
SET @furnitorKryesorArtikull = ''
ELSE 
SET @furnitorKryesorArtikull = 'T_ARTIKULLI.IDFURNITORIKRYESOR in (
		SELECT IDKLIENTFURNITOR 
		FROM dbo.T_KLIENTFURNITOR 
		WHERE ' + @filterFurnitorArt + '1=1 ) AND'

SET @STRFILTER = '1 = 1 AND '+ @filterKartela + @filterpershkrimArt + @kodifikim1 + @kodifikim2 + @filterMonedha + @filterNivelCmimi + @furnitorKryesorArtikull + @ArtCmim + ' 1=1'
DECLARE @taksendermarje VARCHAR(50)
SET @taksendermarje= ISNULL((SELECT NORMAPERQINDJE FROM dbo.T_TAKSAT INNER JOIN dbo.T_NDERMARJE ON dbo.T_TAKSAT.IDTAKSA = dbo.T_NDERMARJE.NIVELTVSH WHERE IDNDERMARJE=@idndermarje),-200)

set @SQTQUERY = '
SELECT T_ARTIKULLI.IDARTIKULLI, T_NIVELCMIMI.KODNIVELCMIMI, T_ARTIKULLI.KODARTIKULLI, T_ARTIKULLI.PERSHKRIMARTIKULLI, CONVERT(DATE, T_CMIMARTIKULLI.DTFILLIMIT, 103) , T_CMIMARTIKULLI.IDMONEDHA, (
	SELECT TOP(1) T_KODBARI.PERSHKRIMI
	FROM T_KODBARI
	WHERE T_KODBARI.IDARTIKULLI = T_ARTIKULLI.IDARTIKULLI
) KODBARI, T_NJESIARTIKULLI.KODNJESIA, n.KODNJESIA as njesi2 ,
-- Shtoi Denisi filtrin filterCmimMePaTVSH, nqs filterCmimMePaTVSH = 1 atere do shfaqet cmimi pa tvsh ne te kundert do shfaqet cmimi me tvsh
CASE WHEN ''' + @filterCmimMePaTVSH  + ''' = ''1''  Then
      		 T_CMIMARTIKULLI.CMIMI
		Else
		  T_CMIMARTIKULLI.CMIMI * (1+isNull(t_taksat.NORMAPERQINDJE,isNull((select NORMAPERQINDJE from T_TAKSAT where IDTAKSA = (select NIVELTVSH from T_NDERMARJE where IDNDERMARJE = '+@idndermarje+')),0))/100)

		 End as CMIMI
  ,
  CASE WHEN ''' + @filterCmimMePaTVSH  + ''' = ''1''  Then
       	 T_CMIMARTIKULLI.CMIMI2
		Else
		  T_CMIMARTIKULLI.CMIMI2 * (1+isNull(t_taksat.NORMAPERQINDJE,isNull((select NORMAPERQINDJE from T_TAKSAT where IDTAKSA = (select NIVELTVSH from T_NDERMARJE where IDNDERMARJE = '+@idndermarje+')),0))/100)
		 End as CMIMI2 , 


T_NIVELCMIMI.PERSHKRIMNIVELCMIMI KODNIVELCMIMI,
t_artikulli.ORIGJINEARTIKULLI prodhuesi, COALESCE( CAST( dbo.T_TAKSAT.NORMAPERQINDJE AS DECIMAL(10,2)), case when '+@taksendermarje+'=-200 then null else CAST( '+@taksendermarje+' AS DECIMAL(10,2)) end ,
null) tvshneCmim
FROM T_ARTIKULLI
left outer JOIN T_NJESIARTIKULLI ON T_NJESIARTIKULLI.IDNJESIA = T_ARTIKULLI.NJESI1ARTIKULLI
left outer join t_njesiartikulli n on n.IDNJESIA = T_ARTIKULLI.NJESI2ARTIKULLI
left outer JOIN T_CMIMARTIKULLI ON T_CMIMARTIKULLI.IDARTIKULLI = T_ARTIKULLI.IDARTIKULLI 
left outer JOIN T_MONEDHA ON T_MONEDHA.IDMONEDHA = T_CMIMARTIKULLI.IDMONEDHA
left outer JOIN T_NIVELCMIMI ON T_NIVELCMIMI.IDNIVELCMIMI = T_CMIMARTIKULLI.IDNIVELCMIMI AND   T_NIVELCMIMI.LLOJINIVELCMIMI=1
left outer join t_taksat on t_taksat.idtaksa=t_artikulli.idtvsh
WHERE T_ARTIKULLI.IDSTATUSDOK = 1 
 AND T_ARTIKULLI.IDNDERMARJE = ' + @idndermarje + '
AND 
    ' + @STRFILTER +' order by kodartikulli'
    
print (@sqtquery)
exec (@SQTQUERY)
GO
IF OBJECT_ID(N'dbo.PRC_RAP_MATURIMI_KONTRATAVE_SHITJES') IS NOT NULL DROP PROCEDURE [dbo].[PRC_RAP_MATURIMI_KONTRATAVE_SHITJES];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROCEDURE [dbo].[PRC_RAP_MATURIMI_KONTRATAVE_SHITJES]
    (
      @filterDtDok VARCHAR(max) ,
      @filterMonedha VARCHAR(max) ,
      @filterFurnitor VARCHAR(max) ,
      @idndermarje VARCHAR(20),
	  @filterDtDokAfatKohor VARCHAR(max)
    )
AS
    SET QUOTED_IDENTIFIER OFF
    DECLARE @STRFUSHAT VARCHAR(max);
    DECLARE @SQTQUERY VARCHAR(MAX);
    DECLARE @SQTQUERY2 VARCHAR(MAX);
    DECLARE @STRFILTER VARCHAR(MAX);
	set @filterDtDokAfatKohor= REPLACE (@filterDtDokAfatKohor , 'T_KOKASHITJE.AFATIKOHOR' , 'CONVERT(DATETIME,CONVERT(DATE,T_KONTRATAFAZA.DATA))' ) 
    SET @STRFILTER = ' 1 = 1 AND ' + @filterDtDok + @filterFurnitor + @filterMonedha +' 1 = 1';
		
    SET @SQTQUERY = '
 (SELECT  IDKONFIGAMBJENTE into #tempkusht
			FROM    T_KUSHTEMPLATE
			INNER JOIN T_KUSHTE ON T_KUSHTEMPLATE.IDKUSHT = T_KUSHTE.IDKUSHT
			INNER JOIN T_ALTERNATIVAKUSHTI ON T_KUSHTEMPLATE.VLERA = T_ALTERNATIVAKUSHTI.IDALTERNATIVEKUSHTI
										WHERE   T_KUSHTE.KODI = ''DOKKONTRATE''
											AND ALTERNATIVA = ''Po''  )
								
								SELECT  DISTINCT
								T_KONFIGAMBJENTE.KODKONFIGAMBJENTE kontrataLloji ,
								T_KOKASHITJE.NRDOK kontrataNrDok,
								T_KOKASHITJE.DTDOK KontrataDtDok,
								T_KOKASHITJE.PERSHKRIMI AS kontrataPershkrimKoka,
								ISNULL(T_KONTRATAFAZA.PERSHKRIMI, '''') AS pershkrimFaza,
								T_KLIENTFURNITOR.EMERTIMIKF AS kontrataFurnitor ,
								T_MONEDHA.MONEDHAKOD AS kontrataMonedha,
								T_KONTRATAFAZA.VLERA AS VleraFaza,
								T_KONTRATAFAZA.DATA AS DataFaza '
    SET @SQTQUERY += '		FROM    T_KOKASHITJE
									INNER JOIN T_TRUPISHITJE ON T_KOKASHITJE.IDSHITJEKOKA = T_TRUPISHITJE.IDSHITJEKOKA
									INNER JOIN T_KLIENTFURNITOR ON T_KOKASHITJE.IDKLIENTFURNITOR = T_KLIENTFURNITOR.IDKLIENTFURNITOR
									INNER JOIN T_MONEDHA ON T_KOKASHITJE.IDMONEDHA = T_MONEDHA.IDMONEDHA
									INNER JOIN T_KONFIGAMBJENTE ON T_KONFIGAMBJENTE.IDKONFIGAMBJENTE = T_KOKASHITJE.IDKONFIGAMBJENTE
									INNER JOIN #tempkusht AS kushtidokkontrate ON kushtidokkontrate.IDKONFIGAMBJENTE = T_KONFIGAMBJENTE.IDKONFIGAMBJENTE
									LEFT OUTER JOIN (SELECT	IDFAZA, IDKONTRATA, PERSHKRIMI, VLERA, DATA, DITE, IDNDERMARRJE, IDPERDORUESI,IDSTATUSDOK 
															FROM  T_KONTRATAFAZA 
													) AS t_kontratafaza ON (IDKONTRATA = T_KOKASHITJE.IDSHITJEKOKA OR idkontrata=0) AND T_KONTRATAFAZA.IDSTATUSDOK = 1  AND ' + @filterDtDokAfatKohor + ' 1=1 
									LEFT OUTER JOIN T_KOKASHITJE shitjeKonvertuar on shitjeKonvertuar.IDFAZA = t_kontratafaza.IDFAZA
							WHERE   T_KOKASHITJE.IDSTATUSDOK = 1 AND T_KONFIGAMBJENTE.IDKATDOK = 1 AND T_KOKASHITJE.IDNDERM = ' + @idndermarje + '  
								AND shitjeKonvertuar.NRDOK is null AND ' + @STRFILTER 

    PRINT ( @SQTQUERY )
    EXEC (@SQTQUERY)
GO
IF OBJECT_ID(N'dbo.PRC_RAP_PLANIFIKIMIRECEPTURA') IS NOT NULL DROP PROCEDURE [dbo].[PRC_RAP_PLANIFIKIMIRECEPTURA];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROCEDURE [dbo].[PRC_RAP_PLANIFIKIMIRECEPTURA]
(
	@IDKOKAPLANIFIKIM varchar(50)
)

AS
BEGIN
declare @SQTQUERY varchar(MAX)
	set @SQTQUERY = '
				
	declare @dtdok varchar(max) =(SELECT k.[DTDOK] as dtFillimPlan FROM [T_KOKAPLANIFIKIM] k where k.IDKOKAPLANIFIKIM='+@IDKOKAPLANIFIKIM+')		
				IF OBJECT_ID(''tempdb..#GJENDJAARTIKUJVE'') IS NOT NULL
				BEGIN
					DROP TABLE #GJENDJAARTIKUJVE
				END

				
			CREATE TABLE	#GJENDJAARTIKUJVE( IDARTIKULLI varchar(max) ,  GJENDJA varchar(max) )

INSERT INTO		#GJENDJAARTIKUJVE
SELECT			T_ARTIKULLI.IDARTIKULLI,			 
				SUM( case when T_KOKAMAGAZINA.IDLLOJDOKUMENTIMAGAZINE = 1 then (CASE WHEN(T_TRUPIMAGAZINA.IDNJESIA=T_ARTIKULLI.NJESI1ARTIKULLI) then T_TRUPIMAGAZINA.SASIA when (T_TRUPIMAGAZINA.IDNJESIA=T_ARTIKULLI.NJESI2ARTIKULLI) then (T_TRUPIMAGAZINA.SASIA*T_ARTIKULLI.KOEFICENTARTIKULLI) end) else - (CASE WHEN(T_TRUPIMAGAZINA.IDNJESIA=T_ARTIKULLI.NJESI1ARTIKULLI) then T_TRUPIMAGAZINA.SASIA when (T_TRUPIMAGAZINA.IDNJESIA=T_ARTIKULLI.NJESI2ARTIKULLI) then (T_TRUPIMAGAZINA.SASIA*T_ARTIKULLI.KOEFICENTARTIKULLI) end) END)    AS GJENDJA
		  

FROM			T_KOKAMAGAZINA
				INNER JOIN T_TRUPIMAGAZINA                     ON T_KOKAMAGAZINA.IDKOKAMAGAZINA = T_TRUPIMAGAZINA.IDKOKAMAGAZINA
			    INNER JOIN T_ARTIKULLI							ON	T_ARTIKULLI.IDARTIKULLI  =  T_TRUPIMAGAZINA.IDARTIKULL
				INNER JOIN T_NJESIADMINISTRATIVE				ON T_NJESIADMINISTRATIVE.IDNJESIADM = T_TRUPIMAGAZINA.IDMAG     				  
				LEFT OUTER JOIN T_DEGEADMINISTRATIVE			ON T_DEGEADMINISTRATIVE.IDDEGEADMINISTRATIVE = T_KOKAMAGAZINA.IDDEGEADMINISTRATIVE	
				LEFT OUTER JOIN T_KUSHTEMPLATE					ON T_KUSHTEMPLATE.IDKONFIGAMBJENTE = T_KOKAMAGAZINA.IDKONFIGAMBJENTE
				LEFT OUTER JOIN T_KUSHTE						ON T_KUSHTE.IDKUSHT = T_KUSHTEMPLATE.IDKUSHT
				LEFT OUTER JOIN T_ALTERNATIVAKUSHTI			ON T_ALTERNATIVAKUSHTI.IDALTERNATIVEKUSHTI = T_KUSHTEMPLATE.VLERA
	      
				 
 WHERE			T_KOKAMAGAZINA.IDSTATUSDOK = 1  AND T_KUSHTE.KODI = ''PM'' AND T_ALTERNATIVAKUSHTI.ALTERNATIVA = ''Po'' 
				AND  T_TRUPIMAGAZINA.idstatusdok=1 AND data<=CONVERT(DATETIME, @dtdok, 103)

group by IDARTIKULLI
SELECT k.[NRDOK] as nrPlan
      ,k.[DTDOK] as dtFillimPlan
      ,[DTREGJ]
      ,k.[SHENIME] as shenimeKoka
      ,k.AFATIKOHOR ,art.KODARTIKULLI as KODARTIKULLIKRYESOR,art.PERSHKRIMARTIKULLI as PERSHKRIMARTIKULLIKRYESOR,CONVERT(NUMERIC(10,2),ISNULL(gja.GJENDJA,0)) as SASIAKTUALE,T_KLIENTFURNITOR.EMERTIMIKF, t.SHENIME as shenimeTrupi, arti.KODARTIKULLI, arti.PERSHKRIMARTIKULLI 
	  ,(CASE WHEN(t.IDNJESIA=art.NJESI1ARTIKULLI) then t.SASIA*ap.KOEFICIENTI when (t.IDNJESIA=art.NJESI2ARTIKULLI) then (t.SASIA*art.KOEFICENTARTIKULLI*ap.KOEFICIENTI) end) as SASIAREC
	  , t.SASIA
	  , T_NJESIARTIKULLI.KODNJESIA as njesia,T_KLIENTFURNITOR.TELKF, T_KLIENTFURNITOR.NIPTKF,
	  T_KOKASHITJE.NRDOK as nrporosie, T_KOKASHITJE.DTDOK  as dtPorosie, t.SASIPERMASE, t.GJERESI, t.GJATESI, T_PERDORUESI.PERDORUESEMRI + '' '' + T_PERDORUESI.PERDORUESMBIEMRI as emerMbiemerPerdoruesi, T_ADRESAKLIENTFURNITOR.ADRESA as adresaKF, T_NDERMARJE.NDERMARJENIPT,ISNULL(gja.GJENDJA,0)-(t.SASIA*ap.KOEFICIENTI) as DIFERENCA
  FROM [T_KOKAPLANIFIKIM] k
  inner join T_TRUPIPLANIFIKIM t on t.IDKOKAPLANIFIKIM = k.IDKOKAPLANIFIKIM
  inner join T_NDERMARJE on T_NDERMARJE.IDNDERMARJE = k.IDNDERMARJE
  inner join T_ARTIKULLI art on art.IDARTIKULLI = t.IDARTIKULLI
  join T_ARTIKULLIPERBERES ap on ap.IDARTIKULLKYESOR = art.IDARTIKULLI
  join T_ARTIKULLI arti on arti.IDARTIKULLI = ap.IDLIDHESEART
  inner join T_NJESIARTIKULLI on T_NJESIARTIKULLI.IDNJESIA = t.IDNJESIA
  inner join T_PERDORUESI on T_PERDORUESI.IDPERDORUES = k.IDPERDORUESI
  left outer join T_TRUPISHITJE on T_TRUPISHITJE.IDSHITJETRUPI = t.IDURDHERPOROSI and IDLLOJVEPRIMI = 1
  left outer  join T_KOKASHITJE on T_KOKASHITJE.IDSHITJEKOKA = T_TRUPISHITJE.IDSHITJEKOKA and T_KOKASHITJE.IDSTATUSDOK <> 2
  left outer join T_KLIENTFURNITOR on T_KLIENTFURNITOR.IDKLIENTFURNITOR = k.IDKLIENTI
  left outer join T_ADRESAKLIENTFURNITOR on T_KLIENTFURNITOR.IDKLIENTFURNITOR = T_ADRESAKLIENTFURNITOR.IDKLIENTFURNITOR and T_ADRESAKLIENTFURNITOR.IDTIPADRESE = 1
  left outer join #GJENDJAARTIKUJVE gja on  gja.IDARTIKULLI = arti.IDARTIKULLI
  where k.IDSTATUSDOK <> 2 and art.IDSTATUSDOK = 1 and T_NJESIARTIKULLI.IDSTATUSDOK = 1 and  DTNDRYSHIMI = (select max(DTNDRYSHIMI) from T_ARTIKULLIPERBERES aperberes where CONVERT(DATETIME, DTNDRYSHIMI, 103)<=CONVERT(DATETIME,@dtdok, 103) and aperberes.IDARTIKULLKYESOR=art.IDARTIKULLI) and k.IDKOKAPLANIFIKIM='+@IDKOKAPLANIFIKIM 
 exec (@SQTQUERY)
 print (@sqtquery)
	
END
GO
IF OBJECT_ID(N'dbo.PRC_RAP_PUNONJES_TEPUNESUAR_RISHTAZI_LARGUAR') IS NOT NULL DROP PROCEDURE [dbo].[PRC_RAP_PUNONJES_TEPUNESUAR_RISHTAZI_LARGUAR];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROCEDURE [dbo].[PRC_RAP_PUNONJES_TEPUNESUAR_RISHTAZI_LARGUAR]
@filterDtDok VARCHAR(MAX),
@filterDtDok1 VARCHAR(MAX),
@filterDtDok2 VARCHAR(MAX),
@filterKodDep VARCHAR(MAX),
@filterKodNenDep VARCHAR(MAX),
@filterNrPersonalPunonjesi VARCHAR(MAX),
@idndermarje varchar(20),
@salt t_pershkrim

AS
declare @SQTQUERY varchar(MAX)
declare @STRFILTER VARCHAR(MAX)
declare @STRFILTERPAGA VARCHAR(MAX)
declare @STRFILTERPUNESIM VARCHAR(MAX)

SET @STRFILTER = '1 = 1 AND '+ @filterNrPersonalPunonjesi + @filterKodDep + @filterKodNenDep + ' 1=1'
OPEN SYMMETRIC KEY Employee_key
   DECRYPTION BY CERTIFICATE EncryptEmp;
SET QUOTED_IDENTIFIER OFF
set nocount on
set @SQTQUERY='

--KRIJOHET TABELE TEMPORARE PER TE RUAJTUR PUNONJESIT E LARGUAR ME QELLIM QE TE KETE NR RENDOR PER CDO RRESHT
CREATE TABLE #PunonjesLarguar (
PunonjesLarguarRowNumber int identity primary key,
PunonjesLarguarDetyra varchar(200),
PunonjesLarguarEmer varchar(1000),
PunonjesLarguarDtFillimi datetime,
PunonjesLarguarDtLargimi datetime, 
PunonjesLarguarNrPersonal varchar(30),
PunonjesLarguarQyteti varchar(30),
PunonjesLarguarDep varchar(50),
PunonjesLarguarNenDep varchar(50),
PunonjesLarguarNrSig varchar(50)

)


insert #PunonjesLarguar (PunonjesLarguarDetyra,PunonjesLarguarEmer,PunonjesLarguarDtFillimi,PunonjesLarguarDtLargimi,PunonjesLarguarNrPersonal,PunonjesLarguarQyteti, PunonjesLarguarDep,PunonjesLarguarNenDep, PunonjesLarguarNrSig) 
SELECT	T_PUNESIM.DETYRA, 
      	dbo. DecryptData(T_PUNONJES.EMER,convert (varbinary,'''+@salt+''')) + '' '' + dbo. DecryptData(T_PUNONJES.ATESIA,convert (varbinary,'''+@salt+'''))+ '' '' + dbo. DecryptData(T_PUNONJES.MBIEMER,convert (varbinary,'''+@salt+''')) 
		AS PunonjesEmer,
	MIN(T_PUNESIM.DTFILLIMI) AS DtFillimi,
	MAX(T_PUNESIM.DTLARGIMI) AS DtLargimi, 
	dbo. DecryptData(T_PUNONJES.NRPERSONAL,convert (varbinary,'''+@salt+'''))NRPERSONAL, 
	T_QYTETI.QYTETIEMRI, 
	T_STRUKTURAADMINISTRATIVE.KODI DEPARTAMENTI, 
	S.KODI NENDEPARTAMENTI, dbo. DecryptData(T_PUNONJES.NRSIG,convert (varbinary,'''+@salt+'''))NRSIG
	
FROM 	T_PUNONJES INNER JOIN
	T_PUNESIM ON dbo.T_PUNESIM.IDPUNONJES = T_PUNONJES.IDPUNONJES
	LEFT OUTER JOIN T_STRUKTURAADMINISTRATIVE ON IDSTRUKTURAADM = T_PUNESIM.IDDEPARTAMENT and T_STRUKTURAADMINISTRATIVE.IDNDERMARJE =  ' + @idndermarje + '
	LEFT OUTER JOIN T_STRUKTURAADMINISTRATIVE s ON s.IDSTRUKTURAADM = T_PUNESIM.IDNENDEPARTAMENT and s.IDNDERMARJE =  ' + @idndermarje + '
	LEFT OUTER JOIN T_QYTETI ON  dbo. DecryptDataNumeric(T_PUNONJES.IDQYTETI,convert (varbinary,'''+@salt+'''))  = T_QYTETI.IDQYTETI
	WHERE T_PUNONJES.IDNDERMARJE = ' + @idndermarje + ' and T_PUNONJES.idstatusdok=1 AND ' + @STRFILTER + '
	
GROUP BY T_PUNONJES.NRSIG, T_PUNONJES.EMER, T_PUNONJES.ATESIA, T_PUNONJES.MBIEMER, T_QYTETI.QYTETIEMRI, 
	T_PUNONJES.NRPERSONAL, T_STRUKTURAADMINISTRATIVE.KODI, s.KODI , T_PUNESIM.DETYRA
HAVING Convert(DATE, MAX(T_PUNESIM.DTLARGIMI ), 103)>= Convert(DATE, ''' + @filterDtDok1 +''', 103)  and CONVERT(DATE,MAX(T_PUNESIM.DTLARGIMI ), 103)<= CONVERT(DATE, ''' + @filterDtDok2 +''' , 103)



--KRIJOHET TABELE TEMPORATE PER TE RUAJTUR PUNONJESIT AKTUAL  ME QELLIM QE TE KETE NR RENDOR PER CDO RRJESHT
CREATE TABLE #PunonjesAktual (
PunonjesAktualRowNumber int identity primary key,
PunonjesAktualDetyra varchar(200),
PunonjesAktualEmer varchar(1000),
PunonjesAktualDtFillimi datetime,
PunonjesAktualDtLargimi datetime, 
PunonjesAktualNrPersonal varchar(30),
PunonjesAktualQyteti varchar(30),
PunonjesAktualDep varchar(50),
PunonjesAktualNenDep varchar(50),
PunonjesAktualNrSig varchar(50),
)


insert #PunonjesAktual (PunonjesAktualDetyra ,PunonjesAktualEmer,PunonjesAktualDtFillimi,PunonjesAktualDtLargimi,PunonjesAktualNrPersonal, PunonjesAktualQyteti, PunonjesAktualDep,PunonjesAktualNenDep, PunonjesAktualNrSig) 
SELECT	T_PUNESIM.DETYRA, 
      	dbo. DecryptData(T_PUNONJES.EMER,convert (varbinary,'''+@salt+''')) + '' '' + dbo. DecryptData(T_PUNONJES.ATESIA,convert (varbinary,'''+@salt+'''))+ '' '' + dbo. DecryptData(T_PUNONJES.MBIEMER,convert (varbinary,'''+@salt+''')) 
		AS PunonjesEmer,
	MIN(T_PUNESIM.DTFILLIMI) AS DtFillimi,
	MAX(T_PUNESIM.DTLARGIMI) AS DtLargimi, 
	dbo. DecryptData(T_PUNONJES.NRPERSONAL,convert (varbinary,'''+@salt+'''))NRPERSONAL, 
	T_QYTETI.QYTETIEMRI, 
	T_STRUKTURAADMINISTRATIVE.KODI DEPARTAMENTI, 
	S.KODI NENDEPARTAMENTI, dbo. DecryptData(T_PUNONJES.NRSIG,convert (varbinary,'''+@salt+'''))NRSIG
	
FROM 	T_PUNONJES INNER JOIN
	T_PUNESIM ON dbo.T_PUNESIM.IDPUNONJES = T_PUNONJES.IDPUNONJES
	LEFT OUTER JOIN T_STRUKTURAADMINISTRATIVE ON IDSTRUKTURAADM = T_PUNESIM.IDDEPARTAMENT and T_STRUKTURAADMINISTRATIVE.IDNDERMARJE =  ' + @idndermarje + '
	LEFT OUTER JOIN T_STRUKTURAADMINISTRATIVE s ON s.IDSTRUKTURAADM = T_PUNESIM.IDNENDEPARTAMENT and s.IDNDERMARJE =  ' + @idndermarje + '
	LEFT OUTER JOIN T_QYTETI ON dbo. DecryptDataNumeric(T_PUNONJES.IDQYTETI,convert (varbinary,'''+@salt+'''))  = T_QYTETI.IDQYTETI
	WHERE T_PUNONJES.IDNDERMARJE = ' + @idndermarje + ' and t_punonjes.idstatusdok=1 AND ' + @STRFILTER + '
GROUP BY T_PUNONJES.NRSIG, T_PUNONJES.EMER, T_PUNONJES.ATESIA, T_PUNONJES.MBIEMER, T_QYTETI.QYTETIEMRI, 
	T_PUNONJES.NRPERSONAL, T_STRUKTURAADMINISTRATIVE.KODI, s.KODI , T_PUNESIM.DETYRA
HAVING Convert(DATE,MAX(T_PUNESIM.DTFILLIMI), 103)>=Convert(DATE, ''' + @filterDtDok1 +''', 103)  and Convert(DATE,MAX(T_PUNESIM.DTFILLIMI), 103)<Convert(DATE, ''' + @filterDtDok2 +''', 103)

select *  from #PunonjesAktual PA full outer join #PunonjesLarguar PL on PA.PunonjesAktualRowNumber=PL.PunonjesLarguarRowNumber
DROP TABLE #PunonjesAktual
DROP TABLE #PunonjesLarguar
'
print(@SQTQUERY)
exec(@SQTQUERY)
GO
IF OBJECT_ID(N'dbo.PRC_RAP_VEPRIME_DITORE_ARKE') IS NOT NULL DROP PROCEDURE [dbo].[PRC_RAP_VEPRIME_DITORE_ARKE];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE procedure [dbo].[PRC_RAP_VEPRIME_DITORE_ARKE]
	(
@filterDtDok VARCHAR(255), 
@IdNdermarje varchar(100)
)

AS
BEGIN
declare @STRFILTER VARCHAR(8000)
declare @SQTQUERY varchar(max)
declare @STRFILTERARKAMEAUTORIZIM VARCHAR(8000)

SET @STRFILTER = '1 = 1 AND '+@filterDtDok+' 1=1'


SET @SQTQUERY = '
SELECT * 
FROM ( 	SELECT T_BANKA.KODIBANKA, T_VEPRIMBANKAKOKA.DATEDOKUMENTI, T_KLIENTFURNITOR.KODKLIENTFURNITOR, KODIBANKA+''_''+CONVERT(VARCHAR(2), DATEDOKUMENTI, 103) NRDOK,
				SUM(CASE LLOJIVEPRIMIT WHEN ''Arketim'' THEN T_VEPRIMBANKATRUPI.VLERAPAGUAR ELSE 0 END) - SUM(CASE LLOJIVEPRIMIT WHEN ''Pagese'' THEN T_VEPRIMBANKATRUPI.VLERAPAGUAR ELSE 0 END) VLERA
		FROM T_BANKA
				INNER JOIN T_VEPRIMBANKAKOKA ON T_VEPRIMBANKAKOKA.IDBANKA = T_BANKA.IDBANKA
				INNER JOIN T_VEPRIMBANKATRUPI ON T_VEPRIMBANKAKOKA.IDKOKA=T_VEPRIMBANKATRUPI.IDKOKA
				INNER JOIN T_KONFIGAMBJENTE ON T_VEPRIMBANKAKOKA.IDKONFIGAMBJENTE=T_KONFIGAMBJENTE.IDKONFIGAMBJENTE --AND ( KODKONFIGAMBJENTE LIKE ''ARKETIM%'' OR KODKONFIGAMBJENTE LIKE ''PAGESE%'')
				INNER JOIN T_KLIENTFURNITOR ON T_VEPRIMBANKATRUPI.IDSUBJEKTI=T_KLIENTFURNITOR.IDKLIENTFURNITOR
				INNER JOIN T_KATEGORINIVELDOK ON T_KONFIGAMBJENTE.IDKATDOK = T_KATEGORINIVELDOK.IDKATDOK AND T_KATEGORINIVELDOK.PERSHKRIMI_sq = ''ARKA''
		WHERE	T_VEPRIMBANKAKOKA.IDSTATUSDOK=1  and T_BANKA.IDSTATUSDOK=1
				AND  T_VEPRIMBANKAKOKA.IDNDERMARJE='+@IdNdermarje+'  
				AND LLOJIVEPRIMIT IN (''Arketim'',''Pagese'')
				AND ' + @STRFILTER +' 
		GROUP BY T_BANKA.KODIBANKA, T_VEPRIMBANKAKOKA.DATEDOKUMENTI, KODKLIENTFURNITOR
	 ) AS A
WHERE VLERA <>0
'
  
END
print (@SQTQUERY)
exec (@SQTQUERY)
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
IF OBJECT_ID(N'dbo.PRC_T_ASETE_AMORTIZIMI_KOKA_SEL_SIPASDateMagNr') IS NOT NULL DROP PROCEDURE [dbo].[PRC_T_ASETE_AMORTIZIMI_KOKA_SEL_SIPASDateMagNr];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROCEDURE [dbo].[PRC_T_ASETE_AMORTIZIMI_KOKA_SEL_SIPASDateMagNr] 
	@IDKONFIGURIMAMBJENTI T_FOR_KEY,
	@DATE_DOKUMENTI T_DATE,
	@IDNJESIADMINISTRATIVE T_FOR_KEY,
	@nrdok t_pershkrim,
	@IDNDERMARJE T_FOR_KEY
AS
BEGIN
	
DECLARE @ERR INT
	if (@IDNJESIADMINISTRATIVE=0)
	SELECT ID_AMORTIZIMI, NR_DOK, IDNIVELI, IDKONFIGURIMAMBJENTI, DATE_DOKUMENTI, DATE_AMORTIZIMI, DATE_REGJISTRIMI, IDNJESIADMINISTRATIVE, SHENIME,
	AMORTIZIMISHTESE_TOTAL, IDNDERVITI, IDLLOJSTANDARTI, IDSTATUSDOK, IDNDERMARJE, IDPERDORUESI, IDKRIJUESI, DTKRIJIMI, DTMODIFIKIMI, IDNIVELGJENERUES,
	IDKONFIGGJENERUES, IDGJENERUES, IDDOKNGA, ID_LLOGKUNDERPARTI, NR_RENDITJE
	FROM T_ASETE_AMORTIZIMI_KOKA 
	WHERE IDKONFIGURIMAMBJENTI = @IDKONFIGURIMAMBJENTI AND DATE_DOKUMENTI = @DATE_DOKUMENTI AND IDNJESIADMINISTRATIVE is null  AND IDNDERMARJE = @IDNDERMARJE 
	AND nr_dok=@nrdok and IDSTATUSDOK<>2
	else 
	SELECT ID_AMORTIZIMI, NR_DOK, IDNIVELI, IDKONFIGURIMAMBJENTI, DATE_DOKUMENTI, DATE_AMORTIZIMI, DATE_REGJISTRIMI, IDNJESIADMINISTRATIVE, SHENIME,
	AMORTIZIMISHTESE_TOTAL, IDNDERVITI, IDLLOJSTANDARTI, IDSTATUSDOK, IDNDERMARJE, IDPERDORUESI, IDKRIJUESI, DTKRIJIMI, DTMODIFIKIMI, IDNIVELGJENERUES,
	IDKONFIGGJENERUES, IDGJENERUES, IDDOKNGA, ID_LLOGKUNDERPARTI, NR_RENDITJE
	FROM T_ASETE_AMORTIZIMI_KOKA 
	WHERE IDKONFIGURIMAMBJENTI = @IDKONFIGURIMAMBJENTI AND DATE_DOKUMENTI = @DATE_DOKUMENTI AND IDNJESIADMINISTRATIVE =@IDNJESIADMINISTRATIVE   AND IDNDERMARJE = @IDNDERMARJE 
	AND nr_dok=@nrdok and IDSTATUSDOK<>2
	
	SET @ERR = @@Error

	RETURN @ERR
END
GO
IF OBJECT_ID(N'dbo.PRC_T_ASETE_AMORTIZIMI_KOKA_SEL_SIPASId') IS NOT NULL DROP PROCEDURE [dbo].[PRC_T_ASETE_AMORTIZIMI_KOKA_SEL_SIPASId];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROCEDURE [dbo].[PRC_T_ASETE_AMORTIZIMI_KOKA_SEL_SIPASId] 
	@IDAmortizimi T_FOR_KEY
AS
BEGIN
	
DECLARE @ERR INT
	
	SELECT ID_AMORTIZIMI, NR_DOK, IDNIVELI, IDKONFIGURIMAMBJENTI, DATE_DOKUMENTI, DATE_AMORTIZIMI, DATE_REGJISTRIMI, IDNJESIADMINISTRATIVE, SHENIME,
	AMORTIZIMISHTESE_TOTAL, IDNDERVITI, IDLLOJSTANDARTI, IDSTATUSDOK, IDNDERMARJE, IDPERDORUESI, IDKRIJUESI, DTKRIJIMI, DTMODIFIKIMI, IDNIVELGJENERUES,
	IDKONFIGGJENERUES, IDGJENERUES, IDDOKNGA, ID_LLOGKUNDERPARTI, NR_RENDITJE
	FROM T_ASETE_AMORTIZIMI_KOKA 
	WHERE ID_AMORTIZIMI=@IDAmortizimi and IDSTATUSDOK<>2
	
	SET @ERR = @@Error

	RETURN @ERR
END
GO
IF OBJECT_ID(N'dbo.PRC_T_ASETE_AMORTIZIMI_KOKA_SEL_SIPASIdGjeneruesi') IS NOT NULL DROP PROCEDURE [dbo].[PRC_T_ASETE_AMORTIZIMI_KOKA_SEL_SIPASIdGjeneruesi];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROCEDURE [dbo].[PRC_T_ASETE_AMORTIZIMI_KOKA_SEL_SIPASIdGjeneruesi] 
	@IDKonfiggjenerues T_FOR_KEY,
	@IDGjenerues T_FOR_KEY
AS
BEGIN
	
DECLARE @ERR INT
	
	SELECT ID_AMORTIZIMI, NR_DOK, IDNIVELI, IDKONFIGURIMAMBJENTI, DATE_DOKUMENTI, DATE_AMORTIZIMI, DATE_REGJISTRIMI, IDNJESIADMINISTRATIVE, SHENIME,
	AMORTIZIMISHTESE_TOTAL, IDNDERVITI, IDLLOJSTANDARTI, IDSTATUSDOK, IDNDERMARJE, IDPERDORUESI, IDKRIJUESI, DTKRIJIMI, DTMODIFIKIMI, IDNIVELGJENERUES,
	IDKONFIGGJENERUES, IDGJENERUES, IDDOKNGA, ID_LLOGKUNDERPARTI, NR_RENDITJE
	FROM T_ASETE_AMORTIZIMI_KOKA 
	WHERE IDGJENERUES=@IDGjenerues and IDKONFIGGJENERUES=@IDKonfiggjenerues and IDSTATUSDOK<>2
	
	SET @ERR = @@Error

	RETURN @ERR
END
GO
IF OBJECT_ID(N'dbo.PRC_T_ASETE_AMORTIZIMI_KOKA_SEL_SIPASMAG_DATEAMORT') IS NOT NULL DROP PROCEDURE [dbo].[PRC_T_ASETE_AMORTIZIMI_KOKA_SEL_SIPASMAG_DATEAMORT];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROCEDURE [dbo].[PRC_T_ASETE_AMORTIZIMI_KOKA_SEL_SIPASMAG_DATEAMORT] 
	@DATE_AMORTIZIMI T_DATE,
	@IDNJESIADMINISTRATIVE T_FOR_KEY,
	@IDLLOJSTANDARTI T_FOR_KEY,
	@IDNDERMARJE T_FOR_KEY
AS
BEGIN
	
DECLARE @ERR INT
	
	SELECT ID_AMORTIZIMI, NR_DOK, IDNIVELI, IDKONFIGURIMAMBJENTI, DATE_DOKUMENTI, DATE_AMORTIZIMI, DATE_REGJISTRIMI, IDNJESIADMINISTRATIVE, SHENIME,
	AMORTIZIMISHTESE_TOTAL, IDNDERVITI, IDLLOJSTANDARTI, IDSTATUSDOK, IDNDERMARJE, IDPERDORUESI, IDKRIJUESI, DTKRIJIMI, DTMODIFIKIMI, IDNIVELGJENERUES,
	IDKONFIGGJENERUES, IDGJENERUES, IDDOKNGA, ID_LLOGKUNDERPARTI, NR_RENDITJE
	FROM T_ASETE_AMORTIZIMI_KOKA 
	WHERE DATE_AMORTIZIMI = @DATE_AMORTIZIMI AND IDNJESIADMINISTRATIVE = @IDNJESIADMINISTRATIVE AND IDNDERMARJE = @IDNDERMARJE 
	AND IDLLOJSTANDARTI = @IDLLOJSTANDARTI AND IDSTATUSDOK = 1
	
	SET @ERR = @@Error

	RETURN @ERR
END
GO
IF OBJECT_ID(N'dbo.PRC_T_ASETE_AMORTIZIMI_KOKA_SEL_SIPASMAG_DATEAMORT_TRUPI') IS NOT NULL DROP PROCEDURE [dbo].[PRC_T_ASETE_AMORTIZIMI_KOKA_SEL_SIPASMAG_DATEAMORT_TRUPI];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROCEDURE [dbo].[PRC_T_ASETE_AMORTIZIMI_KOKA_SEL_SIPASMAG_DATEAMORT_TRUPI] 
	@DATE_AMORTIZIMI T_DATE,
	@IDNJESIADMINISTRATIVE T_FOR_KEY,
	@IDLLOJSTANDARTI T_FOR_KEY,
	@IDNDERMARJE T_FOR_KEY
AS
BEGIN
	
DECLARE @ERR INT
	
	SELECT ID_AMORTIZIMI, NR_DOK, IDNIVELI, IDKONFIGURIMAMBJENTI, DATE_DOKUMENTI, T_ASETE_AMORTIZIMI_KOKA.DATE_AMORTIZIMI, DATE_REGJISTRIMI, T_ASETE_AMORTIZIMI_KOKA.IDNJESIADMINISTRATIVE, SHENIME,
	AMORTIZIMISHTESE_TOTAL, IDNDERVITI, IDLLOJSTANDARTI, IDSTATUSDOK, IDNDERMARJE, IDPERDORUESI, IDKRIJUESI, DTKRIJIMI, DTMODIFIKIMI, IDNIVELGJENERUES,
	IDKONFIGGJENERUES, IDGJENERUES, IDDOKNGA, ID_LLOGKUNDERPARTI, NR_RENDITJE
	FROM T_ASETE_AMORTIZIMI_KOKA 
	INNER JOIN T_ASETE_AMORTIZIMI_TRUPI ON T_ASETE_AMORTIZIMI_TRUPI.IDAMORTIZIMIKOKA = T_ASETE_AMORTIZIMI_KOKA.ID_AMORTIZIMI
	WHERE T_ASETE_AMORTIZIMI_TRUPI.DATE_AMORTIZIMI = @DATE_AMORTIZIMI AND T_ASETE_AMORTIZIMI_TRUPI.IDNJESIADMINISTRATIVE = @IDNJESIADMINISTRATIVE AND IDNDERMARJE = @IDNDERMARJE 
	AND IDLLOJSTANDARTI = @IDLLOJSTANDARTI AND IDSTATUSDOK = 1
	
	SET @ERR = @@Error

	RETURN @ERR
END
GO
IF OBJECT_ID(N'dbo.PRC_T_ASETE_AMORTIZIMI_KOKA_SEL_SIPASMAG_DATE_NENKATDOK') IS NOT NULL DROP PROCEDURE [dbo].[PRC_T_ASETE_AMORTIZIMI_KOKA_SEL_SIPASMAG_DATE_NENKATDOK];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROCEDURE [dbo].[PRC_T_ASETE_AMORTIZIMI_KOKA_SEL_SIPASMAG_DATE_NENKATDOK] 
	@IDKONFIGURIMAMBJENTI T_FOR_KEY,
	@DATE_DOKUMENTI T_DATE,
	@IDNJESIADMINISTRATIVE T_FOR_KEY,
	@IDLLOJSTANDARTI T_FOR_KEY,
	@IDNDERMARJE T_FOR_KEY
AS
BEGIN
	
DECLARE @ERR INT
	
	SELECT ID_AMORTIZIMI, NR_DOK, IDNIVELI, IDKONFIGURIMAMBJENTI, DATE_DOKUMENTI, DATE_AMORTIZIMI, DATE_REGJISTRIMI, IDNJESIADMINISTRATIVE, SHENIME,
	AMORTIZIMISHTESE_TOTAL, IDNDERVITI, IDLLOJSTANDARTI, IDSTATUSDOK, IDNDERMARJE, IDPERDORUESI, IDKRIJUESI, DTKRIJIMI, DTMODIFIKIMI, IDNIVELGJENERUES,
	IDKONFIGGJENERUES, IDGJENERUES, IDDOKNGA, ID_LLOGKUNDERPARTI, NR_RENDITJE
	FROM T_ASETE_AMORTIZIMI_KOKA 
	WHERE IDKONFIGURIMAMBJENTI = @IDKONFIGURIMAMBJENTI AND DATE_DOKUMENTI = @DATE_DOKUMENTI AND IDNJESIADMINISTRATIVE = @IDNJESIADMINISTRATIVE AND IDNDERMARJE = @IDNDERMARJE 
	AND IDLLOJSTANDARTI = @IDLLOJSTANDARTI and IDSTATUSDOK<>2
	
	SET @ERR = @@Error

	RETURN @ERR
END
GO
IF OBJECT_ID(N'dbo.PRC_T_ASETE_AQTSERIALE_SEL_SIPASIDART_ARTIKUJMESERIAL') IS NOT NULL DROP PROCEDURE [dbo].[PRC_T_ASETE_AQTSERIALE_SEL_SIPASIDART_ARTIKUJMESERIAL];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROCEDURE [dbo].[PRC_T_ASETE_AQTSERIALE_SEL_SIPASIDART_ARTIKUJMESERIAL] 
@IDARTIKULLI T_FOR_KEY,
@IDNDERMARJE T_FOR_KEY
AS
BEGIN
	
DECLARE @ERR INT
	
	SELECT ID_AQTSERIAL, AQTSERIALKOD, AQTSERIALPERSHK, IDAQTART, AQTSERIALDATAHYRJE, AQTSERIALDATAMAGAKTIVE, AQTSERIALDATAAMORTFILLESTAR,
	MESERIALPERCOPE, IDNJESIADMINISTRATIVEAKTUALE, IDHISTORIKAKTUALPASERIAL, IDNDERMARJE, IDPERDORUESI, IDKRIJUESI, DTKRIJIMI, DTMODIFIKIMI,
	IDSTATUSDOK
	FROM T_ASETE_AQTSERIALE
	WHERE IDAQTART = @IDARTIKULLI AND IDNDERMARJE = @IDNDERMARJE AND IDSTATUSDOK = 1 AND MESERIALPERCOPE = 0

	SET @ERR = @@Error

	RETURN @ERR
END
GO
IF OBJECT_ID(N'dbo.PRC_T_ASETE_AQTSERIALE_SEL_SIPASIDART_ARTIKUJPASERIAL_PRIND') IS NOT NULL DROP PROCEDURE [dbo].[PRC_T_ASETE_AQTSERIALE_SEL_SIPASIDART_ARTIKUJPASERIAL_PRIND];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROCEDURE [dbo].[PRC_T_ASETE_AQTSERIALE_SEL_SIPASIDART_ARTIKUJPASERIAL_PRIND] 
@IDARTIKULLI T_FOR_KEY,
@IDNDERMARJE T_FOR_KEY
AS
BEGIN
	
DECLARE @ERR INT
	
	SELECT ID_AQTSERIAL, AQTSERIALKOD, AQTSERIALPERSHK, IDAQTART, AQTSERIALDATAHYRJE, AQTSERIALDATAMAGAKTIVE, AQTSERIALDATAAMORTFILLESTAR,
	MESERIALPERCOPE, IDNJESIADMINISTRATIVEAKTUALE, IDHISTORIKAKTUALPASERIAL, T_ASETE_AQTSERIALE.IDNDERMARJE, T_ASETE_AQTSERIALE.IDPERDORUESI, T_ASETE_AQTSERIALE.IDKRIJUESI, 
	T_ASETE_AQTSERIALE.DTKRIJIMI, T_ASETE_AQTSERIALE.DTMODIFIKIMI, T_ASETE_AQTSERIALE.IDSTATUSDOK
	FROM T_ASETE_AQTSERIALE
	INNER JOIN T_ASETE_SERIALE_HISTORIKU ON T_ASETE_AQTSERIALE.ID_AQTSERIAL = T_ASETE_SERIALE_HISTORIKU.IDAQTSERIALE
	WHERE IDAQTART = @IDARTIKULLI AND T_ASETE_AQTSERIALE.IDNDERMARJE = @IDNDERMARJE AND T_ASETE_AQTSERIALE.IDSTATUSDOK = 1 AND T_ASETE_SERIALE_HISTORIKU.IDSTATUSDOK = 1 
	AND MESERIALPERCOPE = 1 AND IDPRINDIFILLESTAR IS NULL

	SET @ERR = @@Error

	RETURN @ERR
END
GO
IF OBJECT_ID(N'dbo.PRC_T_FATURAEINVOICE_KRIJOTABELEINVOICE') IS NOT NULL DROP PROCEDURE [dbo].[PRC_T_FATURAEINVOICE_KRIJOTABELEINVOICE];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROCEDURE  [dbo].[PRC_T_FATURAEINVOICE_KRIJOTABELEINVOICE](
@XML varchar(max)
)
AS

SET QUOTED_IDENTIFIER off

if EXISTS(
       SELECT * FROM information_schema.tables 
       WHERE table_name = 'T_FATURAEINVOICE'
)
DROP TABLE T_FATURAEINVOICE
CREATE  table T_FATURAEINVOICE(Amount varchar(100) null,
DocNumber varchar(100) null,
DocType varchar(100) null,
DueDateTime T_DATE  null,
EIC varchar(100)  null,
PartyType varchar(10)  null,
RecDateTime T_DATE  null,
Status varchar(20)  null)declare @handle intexec sp_xml_preparedocument @handle out, @XMLinsert into T_FATURAEINVOICEselect Amount,DocNumber,DocType,DueDateTime,EIC,PartyType,RecDateTime,[Status] from openxml(@handle, '/Einvoices/Einvoice', 1) with (Amount varchar(100),
DocNumber varchar(100),
DocType varchar(100),
DueDateTime T_DATE,
EIC varchar(100),
PartyType varchar(100),
RecDateTime T_DATE,
Status varchar(100))
GO
IF OBJECT_ID(N'dbo.PRC_T_KOKASHITJE_UPDSTATUSDOKUMENTI') IS NOT NULL DROP PROCEDURE [dbo].[PRC_T_KOKASHITJE_UPDSTATUSDOKUMENTI];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
-- =============================================
-- Author:		ANXHELA MEHMETI
-- Create date: 12/09/2017
-- Description:	Ndryshon statusin e dokumentit
-- =============================================
CREATE PROCEDURE PRC_T_KOKASHITJE_UPDSTATUSDOKUMENTI
	-- Add the parameters for the stored procedure here
	@IDSHITJEKOKA T_AUTO_NUM,
	@IDSTATUSDOK T_AUTO_NUM
AS
BEGIN

	SET NOCOUNT ON;

    UPDATE	T_KOKASHITJE
	SET		IDSTATUSDOK = @IDSTATUSDOK
	WHERE	IDSHITJEKOKA = @IDSHITJEKOKA

END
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
IF OBJECT_ID(N'dbo.SP_existKodLicenca') IS NOT NULL DROP PROCEDURE [dbo].[SP_existKodLicenca];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO

CREATE procedure [dbo].[SP_existKodLicenca]
(
	@kodi varchar(150)
)
As
BEGIN
	DECLARE @Err Int

	Select count(*)
	FROM [T_LICENCA]  
	WHERE (KODLICENCA = @kodi) and Statusi <> 0



	Set @Err = @@Error

	RETURN @Err
End
GO
IF OBJECT_ID(N'dbo.prc_AsistentiArtikuj2NenNiveleCmimiAktiveNePeriudheKohore') IS NOT NULL DROP PROCEDURE [dbo].[prc_AsistentiArtikuj2NenNiveleCmimiAktiveNePeriudheKohore];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROCEDURE [dbo].[prc_AsistentiArtikuj2NenNiveleCmimiAktiveNePeriudheKohore]
AS
BEGIN

IF OBJECT_ID('tempdb..#NIVELET') IS NOT NULL
BEGIN
	DROP TABLE #NIVELET
END
CREATE TABLE #NIVELET(IDARTIKULLI bigint, IDNIVELCMIMI bigint,IDNDERMARJE bigint,IDNIVELCMIMI2 bigint)
DECLARE vendor_cursor CURSOR FOR 
select distinct c.IDARTIKULLI,a.IDNIVELCMIMI, a.IDNDERMARJE,
cast(CONVERT(date, c.DTFILLIMIT)as datetime) FILLIM,cast(CONVERT(time,c.KOHEFILLIMI)as datetime) oreFillim,
cast(CONVERT(date, c.DTMBARIMIT)as datetime) as MBARIM, cast(CONVERT(time, c.KOHEMBARIMI)as datetime) oreMbarim
from T_CMIMARTIKULLI c
inner join T_NIVELCMIMI a on c.IDNIVELCMIMI= a.IDNIVELCMIMI and a.IDPRINDI is null and a.IDNDERMARJE=c.IDNDERMARJE and a.IDSTATUSDOK=1
INNer join T_NIVELCMIMI b on a.IDNIVELCMIMI=b.IDPRINDI and b.IDNDERMARJE=a.IDNDERMARJE and b.IDSTATUSDOK=1
inner join T_CMIMARTIKULLI d on d.IDNIVELCMIMI=b.IDNIVELCMIMI and c.IDARTIKULLI=d.IDARTIKULLI
--where d.IDARTIKULLI=756290

IF OBJECT_ID('tempdb..#FEMIJE') IS NOT NULL
BEGIN
	DROP TABLE #FEMIJE
END
CREATE TABLE #FEMIJE(IDARTIKULLI bigint, IDNIVELCMIMI bigint,IDNDERMARJE bigint,FILLIM DATETIME,oreFillim DATETIME, MBARIM DATETIME, oreMbarim Datetime, IDPRINDI  bigint)
INSERT INTO #FEMIJE
select distinct d.IDARTIKULLI,b.IDNIVELCMIMI, b.IDNDERMARJE,
cast(CONVERT(date, d.DTFILLIMIT)as datetime) FILLIM, cast(CONVERT(time,d.KOHEFILLIMI)as datetime) oreFillim,
cast(CONVERT(date, d.DTMBARIMIT)as datetime) as MBARIM, cast(CONVERT(time, d.KOHEMBARIMI)as datetime) oreMbarim, b.IDPRINDI
from T_CMIMARTIKULLI c
inner join T_NIVELCMIMI a on c.IDNIVELCMIMI= a.IDNIVELCMIMI  and a.IDNDERMARJE=c.IDNDERMARJE and a.IDSTATUSDOK=1
INNer join T_NIVELCMIMI b on a.IDNIVELCMIMI=b.IDPRINDI and b.IDNDERMARJE=a.IDNDERMARJE and b.IDSTATUSDOK=1
inner join T_CMIMARTIKULLI d on d.IDNIVELCMIMI=b.IDNIVELCMIMI and c.IDARTIKULLI=d.IDARTIKULLI
--where d.IDARTIKULLI=756290

declare @IDARTIKULLI varchar(MAX)
declare @IDNIVELCMIMI int
declare @IDNDERMARJE int
declare @FILLIM datetime
declare @MBARIM datetime
declare @OreFILLIM datetime
declare @OreMBARIM datetime

OPEN vendor_cursor 
FETCH NEXT FROM vendor_cursor
INTO @IDARTIKULLI, @IDNIVELCMIMI, @IDNDERMARJE, @FILLIM, @OreFILLIM, @MBARIM, @OreMBARIM
WHILE @@FETCH_STATUS = 0  
BEGIN
        --select * from dbo.getNenNiveleCmimesh(@IDNIVELCMIMI)
		--select nenNivele.*,@IDNIVELCMIMI  from 
		--dbo.getNenNiveleCmimesh(@IDNIVELCMIMI) as nenNivele
		
WITH x (ID, IDPRINDI ) AS
(
    -- anchor:
    SELECT  IDNIVELCMIMI,  IDPRINDI
    FROM T_NIVELCMIMI WITH(NOLOCK)
	WHERE IDPRINDI =@IDNIVELCMIMI
    UNION ALL
    -- recursive:
    SELECT t.IDNIVELCMIMI, t.IDPRINDI
    FROM x 
		INNER JOIN  T_NIVELCMIMI AS t WITH(NOLOCK) ON t.IDPRINDI = x.ID
)
        insert into #NIVELET
		select @IDARTIKULLI, f1.IDNIVELCMIMI, @IDNDERMARJE, f2.IDNIVELCMIMI
		from (select ID from x union all select @IDNIVELCMIMI)  as nenNivele
		inner join (select * from #FEMIJE union all  select @IDARTIKULLI, @IDNIVELCMIMI, @IDNDERMARJE, @FILLIM, @OreFILLIM, @MBARIM, @OreMBARIM, @IDNIVELCMIMI) f1 
		ON f1.IDNIVELCMIMI=nenNivele.id AND f1.IDNDERMARJE=@IDNDERMARJE AND f1.IDARTIKULLI=@IDARTIKULLI, 
		(select ID from x union all select @IDNIVELCMIMI) as nenNivele2
		inner join (select * from #FEMIJE union all  select @IDARTIKULLI, @IDNIVELCMIMI, @IDNDERMARJE, @FILLIM, @OreFILLIM, @MBARIM, @OreMBARIM, @IDNIVELCMIMI) f2 
		ON f2.IDNIVELCMIMI=nenNivele2.id AND f2.IDNDERMARJE=@IDNDERMARJE AND f2.IDARTIKULLI=@IDARTIKULLI 
		where f1.IDNIVELCMIMI<f2.IDNIVELCMIMI AND f1.FILLIM<=f2.MBARIM and f1.MBARIM>=f2.FILLIM and f1.OreFILLIM<=f2.OreMBARIM and f1.oreMbarim>=f2.OreFILLIM

		--select @FILLIM, #FEMIJE.MBARIM, @MBARIM,#FEMIJE.FILLIM, @OreFILLIM, #FEMIJE.OreMBARIM, @OreMBARIM, #FEMIJE.OreFILLIM 
		--from dbo.getNenNiveleCmimesh(@IDNIVELCMIMI) as nenNivele
		--inner join #FEMIJE ON #FEMIJE.IDNIVELCMIMI=nenNivele.id AND #FEMIJE.IDNDERMARJE=@IDNDERMARJE AND #FEMIJE.IDARTIKULLI=@IDARTIKULLI
		--AND @FILLIM<=#FEMIJE.MBARIM and @MBARIM>=#FEMIJE.FILLIM and @OreFILLIM<=#FEMIJE.OreMBARIM and @OreMBARIM>=#FEMIJE.OreFILLIM
	
	FETCH NEXT FROM vendor_cursor   
    INTO @IDARTIKULLI, @IDNIVELCMIMI, @IDNDERMARJE, @FILLIM, @OreFILLIM, @MBARIM, @OreMBARIM
END

CLOSE vendor_cursor;  
DEALLOCATE vendor_cursor;  


SELECT '[Kodi i ndermarrjes, kodi i artikulli, kodi i nivelit te cmimit 1, kodi i nivelit te cmimit 2]: \n' +(
select distinct '[ '+T_NDERMARJE.NDERMARJEKODI +' , '+ T_ARTIKULLI.KODARTIKULLI +' , '+ n1.KODNIVELCMIMI +' , '+ n2.KODNIVELCMIMI+' ]; \n' X
from #NIVELET t1 
inner join T_NDERMARJE on t1.IDNDERMARJE=T_NDERMARJE.IDNDERMARJE
inner join T_ARTIKULLI on t1.IDARTIKULLI= T_artikulli.IDARTIKULLI
inner join T_NIVELCMIMI n1 on n1.IDNIVELCMIMI=t1.IDNIVELCMIMI 
inner join T_NIVELCMIMI n2 on n2.IDNIVELCMIMI=t1.IDNIVELCMIMI2 

ORDER BY X
FOR XML PATH('')) AS Objekti
end

--select * from t_artikulli where KODARTIKULLI='kristi'


--select * from T_CMIMARTIKULLI where IDARTIKULLI=756290
--select * from T_NIVELCMIMI where idnive
GO
IF OBJECT_ID(N'dbo.prc_Asistenti_gjen_te_gjithe_konfigurimet_FD_te_lidhura_me_FKMS_tek_ndermarrjet_buxhetore') IS NOT NULL DROP PROCEDURE [dbo].[prc_Asistenti_gjen_te_gjithe_konfigurimet_FD_te_lidhura_me_FKMS_tek_ndermarrjet_buxhetore];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROCEDURE [dbo].[prc_Asistenti_gjen_te_gjithe_konfigurimet_FD_te_lidhura_me_FKMS_tek_ndermarrjet_buxhetore]
AS
BEGIN
SELECT (SELECT CONVERT(VARCHAR(MAX), n.NDERMARJEKODI) + '-' + CONVERT(VARCHAR(MAX), k.KODKONFIGAMBJENTE) + ',' 
FROM T_KONFIGAMBJENTE k
	INNER JOIN T_NIVELREGJISTRIMI r on k.IDNIVEL=r.IDNIVEL
	INNER JOIN T_NDERMARJE n on k.IDNDERMARJE=n.IDNDERMARJE
	INNER JOIN T_KONFIGAMBJENTE s on s.IDKONFIGAMBJENTE=k.IDSKEMKONT	
WHERE r.KODI='fd' and s.KODKONFIGAMBJENTE='fkms' and n.LLOJI=2 and k.IDSTATUSDOK=1
	AND K.IDKONFIGAMBJENTE NOT IN (SELECT VLERA
									FROM T_KUSHTEMPLATE
										INNER JOIN T_KUSHTE ON T_KUSHTEMPLATE.IDKUSHT=T_KUSHTE.IDKUSHT
										INNER JOIN T_KONFIGAMBJENTE ON T_KUSHTEMPLATE.IDKONFIGAMBJENTE=T_KONFIGAMBJENTE.IDKONFIGAMBJENTE
									WHERE T_KUSHTE.KODI='ZKDM' AND T_KONFIGAMBJENTE.IDKATDOK IN (1, 2))
FOR XML PATH('')) AS Objekti
END
GO
IF OBJECT_ID(N'dbo.prc_Integrim_MerrDatenFunditPerJob') IS NOT NULL DROP PROCEDURE [dbo].[prc_Integrim_MerrDatenFunditPerJob];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROCEDURE [dbo].[prc_Integrim_MerrDatenFunditPerJob] (
	@NDERMARRJEKOD		T_KOD_VAR,	
	@TAG				T_PERSHKRIM
)
AS
BEGIN

	DECLARE @SHPREHJE				AS VARCHAR(8000)

	SET @SHPREHJE='
		SELECT	JAP.VLERAPARAMETRIT
		FROM	T_JOB_AUTOMATIKE JA
				INNER JOIN T_JOB_AUTOMATIKE_PARAMETRA JAP	ON JA.ID_SKEDULERI = JAP.ID_SKEDULERI

		WHERE	JAP.RENDITJAPARAMETRI=1 AND 
				JAP.ID_SKEDULERI IN (SELECT ID_SKEDULERI FROM T_JOB_AUTOMATIKE_PARAMETRA WHERE VLERAPARAMETRIT= ''' + @NDERMARRJEKOD + ''') AND
				JA.EMRI_JOB LIKE ''%/' + @TAG + '''
	'

	EXEC	(@SHPREHJE)
END
GO
IF OBJECT_ID(N'dbo.prc_Integrim_UpdateDatenFunditPerJob') IS NOT NULL DROP PROCEDURE [dbo].[prc_Integrim_UpdateDatenFunditPerJob];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROCEDURE [dbo].[prc_Integrim_UpdateDatenFunditPerJob] (
	@NDERMARRJEKOD		T_KOD_VAR,	
	@TAG				T_PERSHKRIM,	
	@DTFUNDITLEXUAR		VARCHAR(MAX)
)
AS
BEGIN

	DECLARE @SHPREHJE				AS VARCHAR(8000)

	SET @SHPREHJE='
		UPDATE	JAP
		SET		JAP.VLERAPARAMETRIT = ''' + @DTFUNDITLEXUAR + '''

		FROM	T_JOB_AUTOMATIKE JA
				INNER JOIN T_JOB_AUTOMATIKE_PARAMETRA JAP	ON JA.ID_SKEDULERI = JAP.ID_SKEDULERI

		WHERE	JAP.RENDITJAPARAMETRI=1 AND 
				JAP.ID_SKEDULERI IN (SELECT ID_SKEDULERI FROM T_JOB_AUTOMATIKE_PARAMETRA WHERE VLERAPARAMETRIT= ''' + @NDERMARRJEKOD + ''') AND
				JA.EMRI_JOB LIKE ''%/' + @TAG + '''
	'

	EXEC	(@SHPREHJE)
END
GO
IF OBJECT_ID(N'dbo.prc_Integrim_ktheGrupi1Fundor') IS NOT NULL DROP PROCEDURE [dbo].[prc_Integrim_ktheGrupi1Fundor];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
create PROCEDURE [dbo].[prc_Integrim_ktheGrupi1Fundor] (
	@NRSEL AS VARCHAR(MAX),
	@NRCHUNK AS VARCHAR(MAX),
	@DTFUNDITLEXUAR VARCHAR(MAX),
	@NDERMARRJEKOD T_KOD_VAR,
	@PERDORUES T_KOD_VAR
)

AS
BEGIN
DECLARE @SHPREHJE AS VARCHAR(MAX)
DECLARE @SHPREHJE2 AS VARCHAR(8000)
	DECLARE @SHPREHJE3 AS VARCHAR(8000)
	DECLARE @SHPREHJE4 AS VARCHAR(8000)

SET @SHPREHJE = '
SELECT	T_KODIFIKIMARTIKULLI.IDKODIFIKIMI ID, T_KODIFIKIMARTIKULLI.KODKODIFIKIMI, T_KODIFIKIMARTIKULLI.PERSHKRIMKODIFIKIMI,
CASE WHEN T_KODIFIKIMARTIKULLI.DTMODIFIKIMI IS NULL THEN T_KODIFIKIMARTIKULLI.DTKRIJIMI ELSE T_KODIFIKIMARTIKULLI.DTMODIFIKIMI END AS DTMODIFIKIM,T_KODIFIKIMARTIKULLI.IDSTATUSDOK
						FROM T_KODIFIKIMARTIKULLI  						
						left join T_KODIFIKIMARTIKULLI bija on T_KODIFIKIMARTIKULLI.IDKODIFIKIMI = bija.IDPRINDI							
						INNER JOIN T_NDERMARJE ON T_NDERMARJE.IDNDERMARJE =  T_KODIFIKIMARTIKULLI.IDNDERMARJE
						where bija.IDPRINDI is  null and  T_KODIFIKIMARTIKULLI.IDSTATUSDOK in (1,2)
						AND ISNULL(CASE WHEN T_KODIFIKIMARTIKULLI.DTMODIFIKIMI IS NULL 
																THEN T_KODIFIKIMARTIKULLI.DTKRIJIMI 
															ELSE T_KODIFIKIMARTIKULLI.DTMODIFIKIMI END, ''01/01/1920'') > ''' +  @DTFUNDITLEXUAR + ''' 
						and	T_KODIFIKIMARTIKULLI.LLOJKODIFIKIMI = 1	AND NDERMARJEKODI = ''' + @NDERMARRJEKOD + ''' AND T_NDERMARJE.IDSTATUSDOK = 1'
					 
  EXEC (@SHPREHJE)
  PRINT (@SHPREHJE)
END
GO
IF OBJECT_ID(N'dbo.prc_Integrim_ktheMonedhatENdermarjesPasDatesSeFundit') IS NOT NULL DROP PROCEDURE [dbo].[prc_Integrim_ktheMonedhatENdermarjesPasDatesSeFundit];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROCEDURE [dbo].[prc_Integrim_ktheMonedhatENdermarjesPasDatesSeFundit] (
	@NRSEL AS VARCHAR(MAX),
	@NRCHUNK AS VARCHAR(MAX),
	@DTFUNDITLEXUAR VARCHAR(MAX),
	@NDERMARRJEKOD T_KOD_VAR,
	@PERDORUES T_KOD_VAR
)
AS
BEGIN

	DECLARE @SHPREHJE AS VARCHAR(MAX)

	SET @SHPREHJE = '

	SELECT  T_MONEDHA.IDMONEDHA ID, T_MONEDHA.MONEDHAKOD, T_MONEDHA.MONEDHAAKTIV, T_MONEDHA.MONEDHAPERSHK, T_NDERMARJE.NDERMARJEKODI, 
			ISNULL ( COALESCE(T_MONEDHA.DTMODIFIKIMI,T_MONEDHA.DTKRIJIMI), ''01/01/1919'' ) as DTMODIFIKIM, T_MONEDHA.IDSTATUSDOK,
			CASE WHEN T_MONEDHA.IDMONEDHA = T_NDERMARJE.NDERMARJEMON THEN 1 ELSE 0 END monedhaDefault
	FROM	T_MONEDHA
			INNER JOIN T_NDERMARJE ON T_MONEDHA.IDNDERMARJE = T_NDERMARJE.IDNDERMARJE
	WHERE	ISNULL ( COALESCE(T_MONEDHA.DTMODIFIKIMI,T_MONEDHA.DTKRIJIMI), ''01/01/1920'') > ''' +  @DTFUNDITLEXUAR + ''' 
			AND NDERMARJEKODI = ''' + @NDERMARRJEKOD + ''' AND T_NDERMARJE.IDSTATUSDOK = 1

	'
					 
  EXEC (@SHPREHJE)
  PRINT (@SHPREHJE)
END
GO
IF OBJECT_ID(N'dbo.prc_Integrim_lexoAgjentShitjePasDatesSeFundit') IS NOT NULL DROP PROCEDURE [dbo].[prc_Integrim_lexoAgjentShitjePasDatesSeFundit];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROCEDURE [dbo].[prc_Integrim_lexoAgjentShitjePasDatesSeFundit] (
	@NRSEL AS VARCHAR(MAX),
	@DTFUNDITLEXUAR VARCHAR(MAX),
	@NDERMARRJEKOD T_KOD_VAR,
	@PERDORUES T_KOD_VAR
)
AS
BEGIN
DECLARE @SHPREHJE AS VARCHAR(8000)
DECLARE @SHPREHJE1 AS VARCHAR(8000)
DECLARE @AUTORIZIM AS VARCHAR(8000)

IF(@NRSEL <> '')
	SET @NRSEL = 'TOP ' + @NRSEL

IF(@PERDORUES <> '')	
begin
	SET @AUTORIZIM = ' PERDORUESUSERNAME=''' + @PERDORUES + ''' and '
		end
ELSE 
begin
SET @AUTORIZIM = ''
end

SET @SHPREHJE = 'SELECT ' + @NRSEL + ' [KODIAGJENTSHITJE]
      ,[EMRIAGJENTSHITJE]
      ,[MBIEMRIAGJENTSHITJE]
      ,[TELAGJENTSHITJE]
      ,[FAXAGJENTSHITJE]
      ,[EMAILAGJENTSHITJE]
      ,QYTETIKODI
      ,[PERQINDJEAGJENTSHITJE]
      ,[IDLLOGARI]
      ,[IDKONFIG]
	  ,CASE WHEN T_AGJENTSHITJE.DTMODIFIKIMI IS NULL THEN T_AGJENTSHITJE.DTKRIJIMI ELSE T_AGJENTSHITJE.DTMODIFIKIMI END AS DTMODIFIKIM
	  from T_AGJENTSHITJE
	  inner join T_PERDORUESI on T_AGJENTSHITJE.IDPERDORUESMOBILE = T_PERDORUESI.IDPERDORUES
	  INNER JOIN T_NDERMARJE ON T_NDERMARJE.IDNDERMARJE=T_AGJENTSHITJE.IDNDERMARJE
	  LEFT OUTER JOIN T_QYTETI ON T_QYTETI.IDQYTETI=T_AGJENTSHITJE.IDQYTETI
	  WHERE ' + @AUTORIZIM + ' ISNULL(CASE WHEN T_AGJENTSHITJE.DTMODIFIKIMI IS NULL THEN T_AGJENTSHITJE.DTKRIJIMI ELSE T_AGJENTSHITJE.DTMODIFIKIMI END, ''01/01/1920'') > ''' 
	  +	  @DTFUNDITLEXUAR + '''
      AND NDERMARJEKODI = ''' + @NDERMARRJEKOD + ''' AND T_NDERMARJE.IDSTATUSDOK = 1 AND T_AGJENTSHITJE.IDSTATUSDOK = 1
	  ORDER BY DTMODIFIKIM
	  
	'

  exec (@SHPREHJE)
  print(@SHPREHJE)
END
GO
IF OBJECT_ID(N'dbo.prc_Integrim_lexoArkaBankaPasDatesSeFundit') IS NOT NULL DROP PROCEDURE [dbo].[prc_Integrim_lexoArkaBankaPasDatesSeFundit];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROCEDURE [dbo].[prc_Integrim_lexoArkaBankaPasDatesSeFundit] (
	@NRSEL AS VARCHAR(MAX),
	@NRCHUNK AS VARCHAR(MAX),
	@DTFUNDITLEXUAR AS VARCHAR(MAX),
	@NDERMARRJEKOD T_KOD_VAR,
	@PERDORUES T_KOD_VAR
)
AS
BEGIN

DECLARE @SHPREHJE AS VARCHAR(8000)
DECLARE @SHPREHJE1 AS VARCHAR(8000)
DECLARE @SHPREHJE2 AS VARCHAR(8000)
	DECLARE @SHPREHJE3 AS VARCHAR(8000)
	DECLARE @SHPREHJE4 AS VARCHAR(8000)
	DECLARE @SHPREHJE5 AS VARCHAR(8000)
	DECLARE @SHPREHJE6 AS VARCHAR(8000)
	DECLARE @SHPREHJE7 AS VARCHAR(8000)
	DECLARE @AUTORIZIM AS VARCHAR(8000)
	DECLARE @JOAUTORIZIM AS VARCHAR(8000)
	DECLARE @DATEMINIMALE datetime
	SET @DATEMINIMALE = 0

IF(@PERDORUES <> '')	
begin
-- deklarojme kushtet e autorizimeve
	SET @AUTORIZIM = ' 
			AND (IDBANKA in (select IDLIDHESE  from  T_LIDHJEAUTORIZIM  where T_LIDHJEAUTORIZIM.IDSTATUSDOK=1 
			AND IDAUTORIZIMEKOKA in (select IDAUTORIZIMKOKA  from T_AUTORIZIMTRUPI  where IDPERDORUESI=(SELECT IDPERDORUES FROM T_PERDORUESI WHERE IDSTATUSDOK=1 AND PERDORUESUSERNAME=''' + @PERDORUES + ''')) 
			AND IDLLOJI in (select idllojbuxheti from T_LLOJBUXHETI  where KODLLOJBUXHETI=''Banka'') )
			OR IDBANKA not in (select idlidhese from T_LIDHJEAUTORIZIM where IDLLOJI in (select idllojbuxheti from T_LLOJBUXHETI  where KODLLOJBUXHETI=''Banka'') 
			AND T_LIDHJEAUTORIZIM.IDSTATUSDOK=1)) AND T_NDERMARJE.IDSTATUSDOK = 1  '

	SET @JOAUTORIZIM ='
		    AND (IDBANKA in (
		    select IDLIDHESE  from  T_LIDHJEAUTORIZIM  
			JOIN T_AUTORIZIMKOKA ON T_AUTORIZIMKOKA.IDAUTORIZIMEKOKA=T_LIDHJEAUTORIZIM.IDAUTORIZIMEKOKA
			JOIN T_AUTORIZIMTRUPI ON T_AUTORIZIMTRUPI.IDAUTORIZIMKOKA=T_AUTORIZIMKOKA.IDAUTORIZIMEKOKA
					INNER JOIN T_NDERMARJE ON T_AUTORIZIMKOKA.IDNDERMARJE = T_NDERMARJE.IDNDERMARJE
			WHERE T_AUTORIZIMTRUPI.IDPERDORUESI in (SELECT IDPERDORUES FROM T_PERDORUESI WHERE IDSTATUSDOK=1 AND PERDORUESUSERNAME=''' + @PERDORUES + ''') AND  T_NDERMARJE.NDERMARJEKODI=''' + @NDERMARRJEKOD + '''
			AND T_LIDHJEAUTORIZIM.IDSTATUSDOK=2 AND IDLLOJI in (select idllojbuxheti from T_LLOJBUXHETI  where KODLLOJBUXHETI=''Banka''))

			OR (IDBANKA in (select IDLIDHESE  from  T_LIDHJEAUTORIZIM  
			JOIN T_AUTORIZIMKOKA ON T_AUTORIZIMKOKA.IDAUTORIZIMEKOKA=T_LIDHJEAUTORIZIM.IDAUTORIZIMEKOKA
			JOIN T_AUTORIZIMTRUPI ON T_AUTORIZIMTRUPI.IDAUTORIZIMKOKA=T_AUTORIZIMKOKA.IDAUTORIZIMEKOKA
			INNER JOIN T_NDERMARJE ON T_AUTORIZIMKOKA.IDNDERMARJE = T_NDERMARJE.IDNDERMARJE
			WHERE T_AUTORIZIMTRUPI.IDPERDORUESI not in (SELECT IDPERDORUES FROM T_PERDORUESI WHERE IDSTATUSDOK=1 AND PERDORUESUSERNAME=''' + @PERDORUES + ''') 
			AND  T_NDERMARJE.NDERMARJEKODI=''' + @NDERMARRJEKOD + '''
			AND T_LIDHJEAUTORIZIM.IDSTATUSDOK=1 AND IDLLOJI in (select idllojbuxheti from T_LLOJBUXHETI  where KODLLOJBUXHETI=''Banka''))))  '
		end
ELSE 
begin
	SET @AUTORIZIM = ''
	SET @JOAUTORIZIM =''
end
SET @SHPREHJE = 'WITH TRUPIJASHTE AS (
	SELECT IDBANKA, KODIBANKA, EMERBANKA, LLOJARKABANKA ,AKTIV , IDSTATUSDOK, DTMODIFIKIM, MONEDHAKOD, VLERAKURSIT,RK_KUKURECI , ROW_NUMBER() OVER(PARTITION BY TRUPIBRENDA.KODIBANKA   ORDER BY DTMODIFIKIM DESC ) rk FROM(
	SELECT 	 IDBANKA, KODIBANKA, EMERBANKA, LLOJARKABANKA ,AKTIV , IDSTATUSDOK, DTMODIFIKIM, MONEDHAKOD, VLERAKURSIT , ROW_NUMBER() OVER(PARTITION BY KUKURECI.KODIBANKA,DTMODIFIKIM   ORDER BY  idstatusdok) RK_KUKURECI FROM (
SELECT IDBANKA, KODIBANKA, EMERBANKA, LLOJARKABANKA, AKTIV, T_BANKA.IDSTATUSDOK, CASE WHEN T_BANKA.DTMODIFIKIMI IS NULL THEN T_BANKA.DTKRIJIMI ELSE T_BANKA.DTMODIFIKIMI END AS DTMODIFIKIM, T_MONEDHA.MONEDHAKOD, T_KURSET.VLERAKURSIT
	FROM T_BANKA 
	INNER JOIN T_NDERMARJE ON T_NDERMARJE.IDNDERMARJE =  T_BANKA.IDNDERMARJE  
	INNER JOIN T_MONEDHA ON T_BANKA.IDMONEDHABANKA=T_MONEDHA.IDMONEDHA 
	INNER JOIN T_KURSET ON T_KURSET.IDMONEDHA=T_MONEDHA.IDMONEDHA 
	LEFT OUTER JOIN  T_LIDHJEAUTORIZIM ON T_LIDHJEAUTORIZIM.IDLIDHESE=T_BANKA.IDBANKA
	LEFT OUTER JOIN T_AUTORIZIMKOKA ON T_AUTORIZIMKOKA.IDAUTORIZIMEKOKA=T_LIDHJEAUTORIZIM.IDAUTORIZIMEKOKA'

	SET @SHPREHJE1 = ' WHERE ISNULL(CASE WHEN ISNULL(CASE WHEN T_BANKA.DTMODIFIKIMI IS NULL THEN T_BANKA.DTKRIJIMI ELSE T_BANKA.DTMODIFIKIMI END, ''01/01/1920'')>ISNULL(CASE WHEN T_AUTORIZIMKOKA.DTMODIFIKIMI IS NULL THEN T_AUTORIZIMKOKA.DTKRIJIMI ELSE T_AUTORIZIMKOKA.DTMODIFIKIMI END, ''01/01/1920'') 
	THEN 
ISNULL(CASE WHEN T_BANKA.DTMODIFIKIMI IS NULL THEN T_BANKA.DTKRIJIMI ELSE T_BANKA.DTMODIFIKIMI END, ''01/01/1920'')
ELSE ISNULL(CASE WHEN T_AUTORIZIMKOKA.DTMODIFIKIMI IS NULL THEN T_AUTORIZIMKOKA.DTKRIJIMI ELSE T_AUTORIZIMKOKA.DTMODIFIKIMI END, ''01/01/1920'') END,''1/1/1900'') > ''' + @DTFUNDITLEXUAR + '''
	AND NDERMARJEKODI = ''' + @NDERMARRJEKOD + ''' AND T_NDERMARJE.IDSTATUSDOK = 1  AND T_MONEDHA.IDNDERMARJE=T_NDERMARJE.IDNDERMARJE
	' + @AUTORIZIM + ' '

	   IF (CONVERT(datetime, @DTFUNDITLEXUAR) = @DATEMINIMALE)
	SET @SHPREHJE1 += ' AND T_BANKA.IDSTATUSDOK=1 '
	
	 IF(@PERDORUES <> ''  AND CONVERT(datetime, @DTFUNDITLEXUAR) > @DATEMINIMALE)
	  SET @SHPREHJE2 = '    UNION 

	SELECT IDBANKA, KODIBANKA, EMERBANKA, LLOJARKABANKA, AKTIV, 2 IDSTATUSDOK, CASE WHEN T_BANKA.DTMODIFIKIMI IS NULL THEN T_BANKA.DTKRIJIMI ELSE T_BANKA.DTMODIFIKIMI END AS DTMODIFIKIM, '''' MONEDHAKOD, '''' VLERAKURSIT
	FROM T_BANKA 
	INNER JOIN T_NDERMARJE ON T_NDERMARJE.IDNDERMARJE =  T_BANKA.IDNDERMARJE
	LEFT OUTER JOIN  T_LIDHJEAUTORIZIM ON T_LIDHJEAUTORIZIM.IDLIDHESE=T_BANKA.IDBANKA
	LEFT OUTER JOIN T_AUTORIZIMKOKA ON T_AUTORIZIMKOKA.IDAUTORIZIMEKOKA=T_LIDHJEAUTORIZIM.IDAUTORIZIMEKOKA
 WHERE ISNULL(CASE WHEN ISNULL(CASE WHEN T_BANKA.DTMODIFIKIMI IS NULL THEN T_BANKA.DTKRIJIMI ELSE T_BANKA.DTMODIFIKIMI END, ''01/01/1920'')>ISNULL(CASE WHEN T_AUTORIZIMKOKA.DTMODIFIKIMI IS NULL THEN T_AUTORIZIMKOKA.DTKRIJIMI ELSE T_AUTORIZIMKOKA.DTMODIFIKIMI END, ''01/01/1920'') 
	THEN 
ISNULL(CASE WHEN T_BANKA.DTMODIFIKIMI IS NULL THEN T_BANKA.DTKRIJIMI ELSE T_BANKA.DTMODIFIKIMI END, ''01/01/1920'')
ELSE ISNULL(CASE WHEN T_AUTORIZIMKOKA.DTMODIFIKIMI IS NULL THEN T_AUTORIZIMKOKA.DTKRIJIMI ELSE T_AUTORIZIMKOKA.DTMODIFIKIMI END, ''01/01/1920'') END,''1/1/1900'') > ''' + @DTFUNDITLEXUAR + '''

	  AND NDERMARJEKODI = ''' + @NDERMARRJEKOD +'''  AND T_NDERMARJE.IDSTATUSDOK = 1  '+ @JOAUTORIZIM +')KUKURECI
   	) TRUPIBRENDA 
	) ' 

  ELSE
	  SET @SHPREHJE2=')KUKURECI
	  ) TRUPIBRENDA 
	)'

	
SET @SHPREHJE3 = 'SELECT ID, KODIBANKA, EMERBANKA, LLOJARKABANKA ,AKTIV , IDSTATUSDOK, DTMODIFIKIM, MONEDHAKOD, VLERAKURSIT  FROM (SELECT ID, KODIBANKA, EMERBANKA, LLOJARKABANKA ,AKTIV , IDSTATUSDOK, DTMODIFIKIM, MONEDHAKOD, VLERAKURSIT , ROW_NUMBER() OVER (ORDER BY DTMODIFIKIM, ID) AS NR_RRESHTI  FROM (
 '
 --selektojme vetem rreshtin e pare per cdo grupim
SET @SHPREHJE4='
				  SELECT IDBANKA ID, KODIBANKA, EMERBANKA, LLOJARKABANKA ,AKTIV , IDSTATUSDOK, DTMODIFIKIM, MONEDHAKOD, VLERAKURSIT  FROM
					TRUPIJASHTE t
					WHERE t.rk=1 AND t.RK_KUKURECI=1' 
SET @SHPREHJE5 =' ) AS TRUPI ) AS CHUNK '

SET @SHPREHJE6 = ' WHERE  NR_RRESHTI BETWEEN (' + @NRSEL + ' * ' + @NRCHUNK + ' - ' + @NRSEL + ' + 1) AND (' + @NRSEL + ' * ' + @NRCHUNK + ') '	
SET @SHPREHJE7 = ' ORDER BY DTMODIFIKIM ' 

IF (@NRSEL > 0 AND  @NRCHUNK > 0)
BEGIN
  EXEC  (@SHPREHJE+ @SHPREHJE1 + @SHPREHJE2  + @SHPREHJE3 + @SHPREHJE4+ @SHPREHJE5 + @SHPREHJE6 + @SHPREHJE7)
 PRINT (@SHPREHJE);
 PRINT (@SHPREHJE1)
 PRINT (@SHPREHJE2)
 PRINT (@SHPREHJE3)
 PRINT (@SHPREHJE4)
 PRINT (@SHPREHJE5)
 PRINT (@SHPREHJE6)
 PRINT (@SHPREHJE7)
END
ELSE
BEGIN 
  EXEC  (@SHPREHJE+@SHPREHJE1 + @SHPREHJE2 +  @SHPREHJE3+  @SHPREHJE4 +  @SHPREHJE5  + @SHPREHJE7)
   PRINT (@SHPREHJE);
 PRINT (@SHPREHJE1)
 PRINT (@SHPREHJE2)
 PRINT (@SHPREHJE3)
 PRINT (@SHPREHJE4)
 PRINT (@SHPREHJE5)
 PRINT (@SHPREHJE7)
END 
END
GO
IF OBJECT_ID(N'dbo.prc_Integrim_lexoArtikujGjendjeMagPasDatesSeFundit') IS NOT NULL DROP PROCEDURE [dbo].[prc_Integrim_lexoArtikujGjendjeMagPasDatesSeFundit];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROCEDURE [dbo].[prc_Integrim_lexoArtikujGjendjeMagPasDatesSeFundit] (
	@NRSEL				AS VARCHAR(MAX),
	@NRCHUNK			AS VARCHAR(MAX),
	@DTFUNDITLEXUAR		VARCHAR(MAX),
	@NDERMARRJEKOD		T_KOD_VAR,
	@PERDORUES			T_KOD_VAR,
	@MAGKODI			T_KOD_VAR,
	@KODARTIKULLI		T_KOD_VAR,
	@ARTBARKOD			T_KOD_VAR,
	@DETAJIM1			T_KOD_VAR,
	@DETAJIM2			T_KOD_VAR
)
AS
BEGIN

DECLARE @SHPREHJE				AS VARCHAR(MAX)
DECLARE @SHPREHJE3				AS VARCHAR(MAX)
DECLARE @SHPREHJE4				AS VARCHAR(MAX)

DECLARE @TEMPTBL				AS VARCHAR(MAX)
DECLARE @TEMPTBLKAVEPRIME		AS VARCHAR(MAX)
DECLARE @TEMPTBLGJENDJE			AS VARCHAR(MAX)

DECLARE @IDNDERMARRJE			AS VARCHAR(20) = (SELECT CAST(IDNDERMARJE AS VARCHAR(20)) FROM T_NDERMARJE WHERE NDERMARJEKODI = @NDERMARRJEKOD AND IDSTATUSDOK =  1)

IF(@PERDORUES <> '')
	SET @TEMPTBL = '
	CREATE TABLE #T_ARTIKULLI (IDARTIKULLI INT, PRIMARY KEY (IDARTIKULLI))
	INSERT INTO #T_ARTIKULLI 
		SELECT	T_ARTIKULLI.IDARTIKULLI
		FROM	T_ARTIKULLI
				INNER JOIN (
					SELECT	DISTINCT IDLIDHESE  
					FROM	T_LIDHJEAUTORIZIM
							INNER JOIN T_LLOJBUXHETI	ON T_LIDHJEAUTORIZIM.IDLLOJI = T_LLOJBUXHETI.IDLLOJBUXHETI
							INNER JOIN T_AUTORIZIMTRUPI	ON T_AUTORIZIMTRUPI.IDAUTORIZIMKOKA = T_LIDHJEAUTORIZIM.IDAUTORIZIMEKOKA
							INNER JOIN T_PERDORUESI		ON T_AUTORIZIMTRUPI.IDPERDORUESI= T_PERDORUESI.IDPERDORUES
					WHERE	T_LIDHJEAUTORIZIM.IDSTATUSDOK=1  AND KODLLOJBUXHETI=''Artikulli'' AND T_PERDORUESI.IDSTATUSDOK=1 AND T_LIDHJEAUTORIZIM.IDSTATUSDOK = 1 AND PERDORUESUSERNAME=''' + @PERDORUES + ''' 
				) eshteAuto ON T_ARTIKULLI.IDARTIKULLI = eshteAuto.IDLIDHESE
		WHERE	LLOJIART = 0 AND ISHITSHEM = 1  AND T_ARTIKULLI.IDSTATUSDOK=1 AND T_ARTIKULLI.IDNDERMARJE = ' + @IDNDERMARRJE + CASE WHEN @KODARTIKULLI <> '' THEN  + 'AND T_ARTIKULLI.KODARTIKULLI IN (''' + @KODARTIKULLI + ''') ' ELSE + ' ' END + '
							
		UNION ALL

		SELECT	T_ARTIKULLI.IDARTIKULLI
		FROM	T_ARTIKULLI
				LEFT JOIN (
					SELECT	DISTINCT IDLIDHESE  
					FROM	T_LIDHJEAUTORIZIM
							INNER JOIN T_LLOJBUXHETI	ON T_LIDHJEAUTORIZIM.IDLLOJI = T_LLOJBUXHETI.IDLLOJBUXHETI
					WHERE	T_LIDHJEAUTORIZIM.IDSTATUSDOK=1  AND KODLLOJBUXHETI=''Artikulli'' AND T_LIDHJEAUTORIZIM.IDSTATUSDOK = 1 
				)nukEshteAuto ON T_ARTIKULLI.IDARTIKULLI = nukEshteAuto.IDLIDHESE
		WHERE	LLOJIART = 0 AND ISHITSHEM = 1  AND T_ARTIKULLI.IDSTATUSDOK=1 AND nukEshteAuto.IDLIDHESE IS NULL AND T_ARTIKULLI.IDNDERMARJE = ' + @IDNDERMARRJE + CASE WHEN @KODARTIKULLI <> '' THEN  + 'AND T_ARTIKULLI.KODARTIKULLI IN (''' + @KODARTIKULLI + ''') ' ELSE + ' ' END + '
	'
ELSE
	SET @TEMPTBL = '
	CREATE TABLE #T_ARTIKULLI (IDARTIKULLI INT, PRIMARY KEY (IDARTIKULLI))
	INSERT INTO #T_ARTIKULLI 
		SELECT	T_ARTIKULLI.IDARTIKULLI
		FROM	T_ARTIKULLI
		WHERE	LLOJIART = 0 AND ISHITSHEM = 1  AND T_ARTIKULLI.IDSTATUSDOK=1 AND T_ARTIKULLI.IDNDERMARJE = ' + @IDNDERMARRJE + CASE WHEN @KODARTIKULLI <> '' THEN  + 'AND T_ARTIKULLI.KODARTIKULLI IN (''' + @KODARTIKULLI + ''') ' ELSE + ' ' END 

SET @TEMPTBL = @TEMPTBL + '
	
	CREATE TABLE #MagMeAutorizim (IDNJESIADM INT, PRIMARY KEY (IDNJESIADM))
	INSERT INTO #MagMeAutorizim 
	SELECT	DISTINCT *
	FROM	(
				SELECT	T_NJESIADMINISTRATIVE.IDNJESIADM
				FROM	T_NJESIADMINISTRATIVE
						INNER JOIN (
							SELECT	DISTINCT IDLIDHESE  
							FROM	T_LIDHJEAUTORIZIM
									INNER JOIN T_LLOJBUXHETI	ON T_LIDHJEAUTORIZIM.IDLLOJI = T_LLOJBUXHETI.IDLLOJBUXHETI
									INNER JOIN T_AUTORIZIMTRUPI	ON T_AUTORIZIMTRUPI.IDAUTORIZIMKOKA = T_LIDHJEAUTORIZIM.IDAUTORIZIMEKOKA
									INNER JOIN T_PERDORUESI		ON T_AUTORIZIMTRUPI.IDPERDORUESI= T_PERDORUESI.IDPERDORUES
							WHERE	T_LIDHJEAUTORIZIM.IDSTATUSDOK=1  AND KODLLOJBUXHETI=''Magazina'' AND T_PERDORUESI.IDSTATUSDOK=1 AND T_LIDHJEAUTORIZIM.IDSTATUSDOK = 1 AND PERDORUESUSERNAME=''' + @PERDORUES + ''' 
						) eshteAuto ON eshteAuto.IDLIDHESE = T_NJESIADMINISTRATIVE.IDNJESIADM
				WHERE	T_NJESIADMINISTRATIVE.IDSTATUSDOK=1 AND T_NJESIADMINISTRATIVE.IDNDERMARJE = ' + @IDNDERMARRJE + ' ' +  CASE WHEN @MAGKODI <> '' THEN  + 'AND T_NJESIADMINISTRATIVE.KODI IN (''' + @MAGKODI + ''')' ELSE + ' ' END + '

				UNION ALL

				SELECT	T_NJESIADMINISTRATIVE.IDNJESIADM
				FROM	T_NJESIADMINISTRATIVE
						LEFT JOIN (
							SELECT	DISTINCT IDLIDHESE  
							FROM	T_LIDHJEAUTORIZIM
									INNER JOIN T_LLOJBUXHETI	ON T_LIDHJEAUTORIZIM.IDLLOJI = T_LLOJBUXHETI.IDLLOJBUXHETI
							WHERE	T_LIDHJEAUTORIZIM.IDSTATUSDOK=1  AND KODLLOJBUXHETI=''Magazina'' AND T_LIDHJEAUTORIZIM.IDSTATUSDOK = 1 
						)nukeshteAuto ON nukeshteAuto.IDLIDHESE = T_NJESIADMINISTRATIVE.IDNJESIADM
				WHERE	T_NJESIADMINISTRATIVE.IDSTATUSDOK=1 AND T_NJESIADMINISTRATIVE.IDNDERMARJE = ' + @IDNDERMARRJE + ' AND nukEshteAuto.IDLIDHESE IS NULL ' +  CASE WHEN @MAGKODI <> '' THEN  + 'AND T_NJESIADMINISTRATIVE.KODI IN (''' + @MAGKODI + ''')' ELSE + ' ' END + '
			)tot

	CREATE TABLE #KONFIGAMBJENTE (IDKONFIGAMBJENTE INT, PRIMARY KEY (IDKONFIGAMBJENTE))
	INSERT INTO #KONFIGAMBJENTE
		SELECT	DISTINCT FIRSTKONFIG.IDKONFIGAMBJENTE
		FROM	T_KONFIGAMBJENTE FIRSTKONFIG
				LEFT JOIN 
				(	SELECT	IDKONFIGAMBJENTE 
					FROM	t_kushtemplate
							inner join t_kushte on t_kushtemplate.idkusht=t_kushte.idkusht
							inner join T_ALTERNATIVAKUSHTI on t_kushtemplate.vlera=T_ALTERNATIVAKUSHTI.IDALTERNATIVEKUSHTI
					WHERE t_kushte.kodi=''PM'' and  ALTERNATIVA=''jo''
				) SECONDKONFIG ON FIRSTKONFIG.IDKONFIGAMBJENTE=SECONDKONFIG.IDKONFIGAMBJENTE
		WHERE SECONDKONFIG.IDKONFIGAMBJENTE IS NULL AND IDNDERMARJE = ' + @IDNDERMARRJE + '
'
-- Kapim te gjithe artikujt me detajimet perkatese per te cilat jane bere veprime nga data e dhene. Kontrollohen per veprime ne te gjithe magazinat si dhe tbl e historikut nese eshte fshire apo ndryshuar gje
SET @TEMPTBLKAVEPRIME = '
	CREATE TABLE #kaVeprime (IDMAG INT, idart INT, iddet INT, iddet2 INT, DTMODIFIKIMI DATETIME, gjendje FLOAT, cmimibaze FLOAT, PRIMARY KEY (IDMAG, idart,iddet,iddet2))
	INSERT INTO #kaVeprime 
		
		SELECT	NdryshuarMag.IDMAG, NdryshuarMag.IDARTIKULL, iddet= ISNULL(NdryshuarMag.IDDETAJIMI,0), iddet2=ISNULL(NdryshuarMag.IDDETAJIMI2,0), DTMODIFIKIMI=MAX(NdryshuarMag.DTMODIFIKIMI), gjendje= SUM(ISNULL(GJENDJE,0)), cmimibaze = MAX(ISNULL(CMIMBAZE.cmimibaze, 0))
		
		FROM	(	SELECT	IDMAG, IDARTIKULL, IDDETAJIMI, IDDETAJIMI2, DTMODIFIKIMI = max(DTMODIFIKIMI)
					FROM	(
								SELECT	T_TRUPIMAGAZINA.IDMAG, IDARTIKULL, IDDETAJIMI=isnull(IDDETAJIMI,0), IDDETAJIMI2=isnull(IDDETAJIMI2,0), DTMODIFIKIMI=CASE WHEN T_KOKAMAGAZINA.DTMODIFIKIMI IS NULL THEN T_KOKAMAGAZINA.DTKRIJIMI ELSE T_KOKAMAGAZINA.DTMODIFIKIMI END
								FROM	#T_ARTIKULLI 
										INNER JOIN T_TRUPIMAGAZINA			ON T_TRUPIMAGAZINA.IDARTIKULL = #T_ARTIKULLI .IDARTIKULLI
										INNER JOIN T_KOKAMAGAZINA			ON T_KOKAMAGAZINA.IDKOKAMAGAZINA = T_TRUPIMAGAZINA.IDKOKAMAGAZINA	
										INNER JOIN #MagMeAutorizim 			ON #MagMeAutorizim.IDNJESIADM = T_TRUPIMAGAZINA.IDMAG
										INNER JOIN #KONFIGAMBJENTE			ON #KONFIGAMBJENTE.IDKONFIGAMBJENTE = T_KOKAMAGAZINA.IDKONFIGAMBJENTE	
								WHERE	IDNDERM = ' + @IDNDERMARRJE + ' 
										AND ISNULL(CASE WHEN T_KOKAMAGAZINA.DTMODIFIKIMI IS NULL THEN T_KOKAMAGAZINA.DTKRIJIMI ELSE T_KOKAMAGAZINA.DTMODIFIKIMI END, ''01/01/1920'') >=''' +  @DTFUNDITLEXUAR  + '''
								UNION ALL
								SELECT	T_TRUPIMAGAZINAHISTORIK.IDMAG, IDARTIKULL, IDDETAJIMI=isnull(IDDETAJIMI,0), IDDETAJIMI2=isnull(IDDETAJIMI2,0), DTMODIFIKIMI=CASE WHEN T_KOKAMAGAZINAHISTORIK.DTMODIFIKIMI IS NULL THEN T_KOKAMAGAZINAHISTORIK.DTKRIJIMI ELSE T_KOKAMAGAZINAHISTORIK.DTMODIFIKIMI END
								FROM	#T_ARTIKULLI 
										INNER JOIN T_TRUPIMAGAZINAHISTORIK	ON T_TRUPIMAGAZINAHISTORIK.IDARTIKULL = #T_ARTIKULLI .IDARTIKULLI										
										INNER JOIN T_KOKAMAGAZINAHISTORIK	ON T_KOKAMAGAZINAHISTORIK.IDKOKAMAGAZINA = T_TRUPIMAGAZINAHISTORIK.IDKOKAMAGAZINA	
										INNER JOIN #MagMeAutorizim 			ON #MagMeAutorizim.IDNJESIADM = T_TRUPIMAGAZINAHISTORIK.IDMAG
										INNER JOIN #KONFIGAMBJENTE			ON #KONFIGAMBJENTE.IDKONFIGAMBJENTE = T_KOKAMAGAZINAHISTORIK.IDKONFIGAMBJENTE	
								WHERE	IDNDERM = ' + @IDNDERMARRJE + ' 
										AND ISNULL(CASE WHEN T_KOKAMAGAZINAHISTORIK.DTMODIFIKIMI IS NULL THEN T_KOKAMAGAZINAHISTORIK.DTKRIJIMI ELSE T_KOKAMAGAZINAHISTORIK.DTMODIFIKIMI END, ''01/01/1920'') >=''' +  @DTFUNDITLEXUAR  + '''
							)Ndryshuar
					GROUP BY IDMAG, IDARTIKULL, IDDETAJIMI, IDDETAJIMI2
				)NdryshuarMag

				LEFT JOIN (
					SELECT	T_TRUPIMAGAZINA.IDMAG, T_TRUPIMAGAZINA.IDARTIKULL, IDDETAJIMI=ISNULL(T_TRUPIMAGAZINA.IDDETAJIMI,0), IDDETAJIMI2=ISNULL(T_TRUPIMAGAZINA.IDDETAJIMI2,0),
							GJENDJE = ROUND((SUM(CASE T_KOKAMAGAZINA.IDLLOJDOKUMENTIMAGAZINE WHEN 1 THEN (T_TRUPIMAGAZINA.SASIA * T_TRUPIMAGAZINA.KOEFICENTI) ELSE 0 END) 
									- SUM(CASE T_KOKAMAGAZINA.IDLLOJDOKUMENTIMAGAZINE WHEN 2 THEN (T_TRUPIMAGAZINA.SASIA * T_TRUPIMAGAZINA.KOEFICENTI) ELSE 0 END)),
									  10)




					FROM	#T_ARTIKULLI 
							INNER JOIN	T_TRUPIMAGAZINA		ON T_TRUPIMAGAZINA.IDARTIKULL = #T_ARTIKULLI .IDARTIKULLI
							INNER JOIN	T_KOKAMAGAZINA		ON T_KOKAMAGAZINA.IDKOKAMAGAZINA = T_TRUPIMAGAZINA.IDKOKAMAGAZINA 
							INNER JOIN  #MagMeAutorizim 	ON #MagMeAutorizim.IDNJESIADM = T_TRUPIMAGAZINA.IDMAG			
							INNER JOIN	#KONFIGAMBJENTE		ON #KONFIGAMBJENTE.IDKONFIGAMBJENTE = T_KOKAMAGAZINA.IDKONFIGAMBJENTE	 
					WHERE	T_KOKAMAGAZINA.IDSTATUSDOK = 1 AND T_KOKAMAGAZINA.IDNDERM = ' + @IDNDERMARRJE + ' 
					GROUP BY T_TRUPIMAGAZINA.IDMAG, T_TRUPIMAGAZINA.IDARTIKULL, T_TRUPIMAGAZINA.IDDETAJIMI, T_TRUPIMAGAZINA.IDDETAJIMI2, T_TRUPIMAGAZINA.SASIA
				) GJENDJATANI ON GJENDJATANI.IDARTIKULL= NdryshuarMag.IDARTIKULL AND GJENDJATANI.IDDETAJIMI = NdryshuarMag.IDDETAJIMI AND GJENDJATANI.IDDETAJIMI2 = NdryshuarMag.IDDETAJIMI2 AND GJENDJATANI.IDMAG = NdryshuarMag.IDMAG 
				
				LEFT JOIN (
					SELECT	T_ARTIKULLI.IDARTIKULLI, cmimibaze=MAX(ISNULL(T_CMIMARTIKULLI.CMIMI, 0))
					FROM	T_ARTIKULLI
							INNER JOIN T_CMIMARTIKULLI ON T_CMIMARTIKULLI.IDARTIKULLI=T_ARTIKULLI.IDARTIKULLI
							INNER JOIN T_NIVELCMIMI ON T_NIVELCMIMI.IDNIVELCMIMI = T_CMIMARTIKULLI.IDNIVELCMIMI
					WHERE	T_ARTIKULLI.IDNDERMARJE  = ' + @IDNDERMARRJE + ' AND NIVELCMIMIBAZE=1 AND T_NIVELCMIMI.IDSTATUSDOK=1 AND LLOJINIVELCMIMI=0 AND T_ARTIKULLI.IDSTATUSDOK=1 AND T_CMIMARTIKULLI.IDSTATUSDOK = 1 
					GROUP BY T_ARTIKULLI.IDARTIKULLI
				)CMIMBAZE ON CMIMBAZE.IDARTIKULLI = NdryshuarMag.IDARTIKULL
				
				LEFT JOIN (
					SELECT	T_DETAJIMART.IDARTIKULLI, T_DETAJIMARTIKULLI.IDDETAJIMARTIKULLI, T_DETAJIMARTIKULLI.KODDETAJIMARTIKULLI
					FROM	T_DETAJIMART
							INNER JOIN  T_DETAJIMARTIKULLI		ON T_DETAJIMART.IDDETAJIMARTIKULLI=T_DETAJIMARTIKULLI.IDDETAJIMARTIKULLI
					WHERE	T_DETAJIMART.LLOJDETAJIM=1 AND T_DETAJIMARTIKULLI.LLOJDETAJIMARTIKULLI=1 AND T_DETAJIMARTIKULLI.IDNDERMARJE = ' + @IDNDERMARRJE + '
				) DETAJIME ON NdryshuarMag.IDARTIKULL=DETAJIME.IDARTIKULLI AND NdryshuarMag.IDDETAJIMI=DETAJIME.IDDETAJIMARTIKULLI		
		
		WHERE 1=1 ' + -- eshte rene ne marreveshje qe kodbari do te jete edhe si detajim ne kete rast, ne menyre qe te shfaqet gjendja
		CASE WHEN @ARTBARKOD <> '' THEN  + 'AND DETAJIME.KODDETAJIMARTIKULLI IN (''' + @ARTBARKOD + ''')' ELSE + ' ' END + '
		GROUP BY NdryshuarMag.IDMAG, NdryshuarMag.IDARTIKULL, NdryshuarMag.IDDETAJIMI, NdryshuarMag.IDDETAJIMI2
'

-- Kthejme fiks fushat qe kerkohen ...
SET @SHPREHJE = '
-- Seksioni perfundimtar
SELECT KODARTIKULLI, PERSHKRIMARTIKULLI, BARKOD, KODNJESIA1, KODI, gjendje, DTMODIFIKIM, cmimibaze, DETAJIM1, DETAJIM2 
FROM
(
	SELECT  ROW_NUMBER() OVER (ORDER BY DTMODIFIKIM, KODARTIKULLI) AS NR_RRESHTI, KODARTIKULLI, PERSHKRIMARTIKULLI, BARKOD, KODNJESIA1, KODI, gjendje, DTMODIFIKIM, cmimibaze, ISNULL(DETAJIM1, '''') DETAJIM1, ISNULL(DETAJIM2, '''') DETAJIM2
	FROM (
		SELECT KODARTIKULLI, PERSHKRIMARTIKULLI, BARKOD=(CASE WHEN GJENDJE.iddet IS NULL OR  GJENDJE.iddet = 0 THEN ''Pa Detatime'' ELSE DETAJIME.KODDETAJIMARTIKULLI END),  NJESI1.KODNJESIA AS KODNJESIA1, 
		T_NJESIADMINISTRATIVE.KODI, GJENDJE.gjendje, maxDate.dtmodifikimi as DTMODIFIKIM, T_NJESIADMINISTRATIVE.IDNJESIADM, GJENDJE.cmimibaze,
		DETAJIME1.KODDETAJIMARTIKULLI DETAJIM1, DETAJIME2.KODDETAJIMARTIKULLI DETAJIM2
		FROM	#kaVeprime	GJENDJE
				INNER JOIN (
					SELECT	vep.idart, vep.iddet, vep.iddet2, DTMODIFIKIMI=MAX(vep.DTMODIFIKIMI)
					FROM	#kaVeprime vep
					GROUP BY vep.idart, vep.iddet, vep.iddet2
				)maxDate ON maxDate.idart=GJENDJE.idart AND maxDate.iddet=GJENDJE.iddet AND maxDate.iddet2=GJENDJE.iddet2
				INNER JOIN T_ARTIKULLI					ON GJENDJE.idart=T_ARTIKULLI.IDARTIKULLI
				INNER JOIN T_NJESIARTIKULLI AS NJESI1	ON T_ARTIKULLI.NJESI1ARTIKULLI = NJESI1.IDNJESIA
				INNER JOIN T_NJESIADMINISTRATIVE		ON T_NJESIADMINISTRATIVE.IDNJESIADM = GJENDJE.idmag
				INNER JOIN #MagMeAutorizim auto			ON auto.IDNJESIADM = T_NJESIADMINISTRATIVE.IDNJESIADM				
				LEFT JOIN 
				(
					SELECT	T_DETAJIMART.IDARTIKULLI, T_DETAJIMARTIKULLI.IDDETAJIMARTIKULLI, T_DETAJIMARTIKULLI.KODDETAJIMARTIKULLI
					FROM	T_DETAJIMART
							INNER JOIN  T_DETAJIMARTIKULLI		ON T_DETAJIMART.IDDETAJIMARTIKULLI=T_DETAJIMARTIKULLI.IDDETAJIMARTIKULLI
					WHERE	T_DETAJIMART.LLOJDETAJIM=1 AND T_DETAJIMARTIKULLI.LLOJDETAJIMARTIKULLI=1 AND T_DETAJIMARTIKULLI.IDNDERMARJE  = ' + @IDNDERMARRJE + '
				) DETAJIME ON T_ARTIKULLI.IDARTIKULLI=DETAJIME.IDARTIKULLI AND GJENDJE.iddet=DETAJIME.IDDETAJIMARTIKULLI
				LEFT JOIN T_DETAJIMARTIKULLI DETAJIME1 ON GJENDJE.iddet = DETAJIME1.IDDETAJIMARTIKULLI
				LEFT JOIN T_DETAJIMARTIKULLI DETAJIME2 ON GJENDJE.iddet2 = DETAJIME2.IDDETAJIMARTIKULLI
	) AS PAMJE 
	WHERE	1=1 AND '	+ CASE WHEN @DETAJIM1 = '' THEN + ' 1 = 1 '	ELSE + ' DETAJIM1 = ''' + @DETAJIM1 + ''' '	END + '
			AND ' 		+ CASE WHEN @DETAJIM2 = '' THEN + ' 1 = 1 '	ELSE + ' DETAJIM2 = ''' + @DETAJIM2 + ''' '	END + '
) AS CHUNK'
SET @SHPREHJE3 = ' WHERE  NR_RRESHTI BETWEEN (' + @NRSEL + ' * ' + @NRCHUNK + ' - ' + @NRSEL + ' + 1) AND (' + @NRSEL + ' * ' + @NRCHUNK + ') '	
SET @SHPREHJE4 = ' ORDER BY DTMODIFIKIM, KODARTIKULLI, DETAJIM1, DETAJIM2 ' 

IF (@NRSEL > 0 AND  @NRCHUNK > 0)
	BEGIN
	  PRINT(@TEMPTBL); PRINT (@TEMPTBLKAVEPRIME); PRINT( @TEMPTBLGJENDJE ); PRINT( @SHPREHJE ); PRINT ( @SHPREHJE3 ); PRINT ( @SHPREHJE4)
	  EXEC (@TEMPTBL + @TEMPTBLKAVEPRIME + @TEMPTBLGJENDJE + @SHPREHJE + @SHPREHJE3 + @SHPREHJE4)
	END
ELSE
	BEGIN 
	  PRINT(@TEMPTBL); PRINT (@TEMPTBLKAVEPRIME); PRINT ( @TEMPTBLGJENDJE ); PRINT( @SHPREHJE ); PRINT(@SHPREHJE4);
	  EXEC (@TEMPTBL + @TEMPTBLKAVEPRIME + @TEMPTBLGJENDJE + @SHPREHJE + @SHPREHJE4)
	END 
END
GO
IF OBJECT_ID(N'dbo.prc_Integrim_lexoBarkodeArtikullPasDatesSeFundit') IS NOT NULL DROP PROCEDURE [dbo].[prc_Integrim_lexoBarkodeArtikullPasDatesSeFundit];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROCEDURE [dbo].[prc_Integrim_lexoBarkodeArtikullPasDatesSeFundit] (
	@NRSEL AS VARCHAR(MAX),
	@NRCHUNK AS VARCHAR(MAX),
	@DTFUNDITLEXUAR VARCHAR(MAX),
	@NDERMARRJEKOD T_KOD_VAR,
	@PERDORUES T_KOD_VAR
)
AS
BEGIN

DECLARE @SHPREHJE AS VARCHAR(8000)
DECLARE @SHPREHJE1 AS VARCHAR(8000)
DECLARE @SHPREHJE2 AS VARCHAR(8000)
DECLARE @SHPREHJE3 AS VARCHAR(8000)
DECLARE @SHPREHJE4 AS VARCHAR(8000)

DECLARE @AUTORIZIM AS VARCHAR(8000)
DECLARE @JOAUTORIZIM AS VARCHAR(8000)
DECLARE @DATEMINIMALE datetime
SET @DATEMINIMALE = 0

IF(@PERDORUES <> '')	
begin
-- deklarojme kushtet e autorizimeve
	SET @AUTORIZIM = ' 
			AND (T_ARTIKULLI.IDARTIKULLI  in (select IDLIDHESE  from  T_LIDHJEAUTORIZIM  where T_LIDHJEAUTORIZIM.IDSTATUSDOK=1 
			AND IDAUTORIZIMEKOKA in (select IDAUTORIZIMKOKA  from T_AUTORIZIMTRUPI  where IDPERDORUESI=(SELECT IDPERDORUES FROM T_PERDORUESI WHERE IDSTATUSDOK=1 AND PERDORUESUSERNAME=''' + @PERDORUES + ''')) 
			AND IDLLOJI in (select idllojbuxheti from T_LLOJBUXHETI  where KODLLOJBUXHETI=''Artikulli'') )
			OR T_ARTIKULLI.IDARTIKULLI  not in (select idlidhese from T_LIDHJEAUTORIZIM where IDLLOJI in (select idllojbuxheti from T_LLOJBUXHETI  where KODLLOJBUXHETI=''Artikulli'') 
			AND T_LIDHJEAUTORIZIM.IDSTATUSDOK=1)) AND T_NDERMARJE.IDSTATUSDOK = 1  '

	SET @JOAUTORIZIM =' and
		     (T_ARTIKULLI.IDARTIKULLI  in (
		    select IDLIDHESE  from  T_LIDHJEAUTORIZIM  
			JOIN T_AUTORIZIMKOKA ON T_AUTORIZIMKOKA.IDAUTORIZIMEKOKA=T_LIDHJEAUTORIZIM.IDAUTORIZIMEKOKA
			JOIN T_AUTORIZIMTRUPI ON T_AUTORIZIMTRUPI.IDAUTORIZIMKOKA=T_AUTORIZIMKOKA.IDAUTORIZIMEKOKA
			INNER JOIN T_NDERMARJE ON T_AUTORIZIMKOKA.IDNDERMARJE = T_NDERMARJE.IDNDERMARJE
			WHERE T_AUTORIZIMTRUPI.IDPERDORUESI in (SELECT IDPERDORUES FROM T_PERDORUESI WHERE IDSTATUSDOK=1 AND PERDORUESUSERNAME=''' + @PERDORUES + ''') AND  T_NDERMARJE.NDERMARJEKODI=''' + @NDERMARRJEKOD + '''
			AND T_LIDHJEAUTORIZIM.IDSTATUSDOK=2 AND IDLLOJI in (select idllojbuxheti from T_LLOJBUXHETI  where KODLLOJBUXHETI=''Artikulli'')  )

			OR (T_ARTIKULLI.IDARTIKULLI   in (select IDLIDHESE  from  T_LIDHJEAUTORIZIM  
			JOIN T_AUTORIZIMKOKA ON T_AUTORIZIMKOKA.IDAUTORIZIMEKOKA=T_LIDHJEAUTORIZIM.IDAUTORIZIMEKOKA
			JOIN T_AUTORIZIMTRUPI ON T_AUTORIZIMTRUPI.IDAUTORIZIMKOKA=T_AUTORIZIMKOKA.IDAUTORIZIMEKOKA
			INNER JOIN T_NDERMARJE ON T_AUTORIZIMKOKA.IDNDERMARJE = T_NDERMARJE.IDNDERMARJE
			WHERE T_AUTORIZIMTRUPI.IDPERDORUESI not in (SELECT IDPERDORUES FROM T_PERDORUESI WHERE IDSTATUSDOK=1 AND PERDORUESUSERNAME=''' + @PERDORUES + ''') 
			AND  T_NDERMARJE.NDERMARJEKODI=''' + @NDERMARRJEKOD + '''
			AND T_LIDHJEAUTORIZIM.IDSTATUSDOK=1 AND IDLLOJI in (select idllojbuxheti from T_LLOJBUXHETI  where KODLLOJBUXHETI=''Artikulli'')  )))  '
		end
ELSE 
begin
	SET @AUTORIZIM = ''
	SET @JOAUTORIZIM =''
end


	
	SET @SHPREHJE1=' 
	 SELECT T_ARTIKULLI.IDARTIKULLI, KODARTIKULLI, PERSHKRIMARTIKULLI, PERSHKRIMIANGARTIKULLI,case when T_KODBARI.[NJESIA] = 1 then NJESI1.KODNJESIA else NJESI2.KODNJESIA end AS KODNJESIA, T_KODBARI.IDKODBARI, T_KODBARI.PERSHKRIMI as BARKODI, ISNULL(CASE WHEN T_ARTIKULLI.DTMODIFIKIMI IS NULL THEN T_ARTIKULLI.DTKRIJIMI ELSE T_ARTIKULLI.DTMODIFIKIMI END, ''01/01/1919'') as DTMODIFIKIMI
	  FROM T_ARTIKULLI
	  inner join T_KODBARI on T_ARTIKULLI.IDARTIKULLI = T_KODBARI.[IDARTIKULLI]
		  INNER JOIN T_NDERMARJE ON T_NDERMARJE.IDNDERMARJE =  T_ARTIKULLI.IDNDERMARJE
		  LEFT OUTER JOIN T_NJESIARTIKULLI AS NJESI1 ON T_ARTIKULLI.NJESI1ARTIKULLI = NJESI1.IDNJESIA
		  LEFT OUTER JOIN T_NJESIARTIKULLI AS NJESI2 ON T_ARTIKULLI.NJESI2ARTIKULLI = NJESI2.IDNJESIA		 
		  LEFT OUTER JOIN  T_LIDHJEAUTORIZIM ON T_LIDHJEAUTORIZIM.IDLIDHESE=T_ARTIKULLI.IDARTIKULLI
		  LEFT OUTER JOIN T_AUTORIZIMKOKA ON T_AUTORIZIMKOKA.IDAUTORIZIMEKOKA=T_LIDHJEAUTORIZIM.IDAUTORIZIMEKOKA
			WHERE '
		SET @SHPREHJE3='  ISNULL(CASE WHEN ISNULL(CASE WHEN T_ARTIKULLI.DTMODIFIKIMI IS NULL THEN T_ARTIKULLI.DTKRIJIMI ELSE T_ARTIKULLI.DTMODIFIKIMI END, ''01/01/1920'')>ISNULL(CASE WHEN								T_AUTORIZIMKOKA.DTMODIFIKIMI IS	NULL THEN T_AUTORIZIMKOKA.DTKRIJIMI ELSE T_AUTORIZIMKOKA.DTMODIFIKIMI END, ''01/01/1920'') 
				THEN 
			ISNULL(CASE WHEN T_ARTIKULLI.DTMODIFIKIMI IS NULL THEN T_ARTIKULLI.DTKRIJIMI ELSE T_ARTIKULLI.DTMODIFIKIMI END, ''01/01/1920'')
			ELSE ISNULL(CASE WHEN T_AUTORIZIMKOKA.DTMODIFIKIMI IS NULL THEN T_AUTORIZIMKOKA.DTKRIJIMI ELSE T_AUTORIZIMKOKA.DTMODIFIKIMI END, ''01/01/1920'') END,''1/1/1900'') > ''' +								@DTFUNDITLEXUAR + ''' and LLOJIART = 0 AND ISHITSHEM = 1  ' + @AUTORIZIM + ' AND NDERMARJEKODI = ''' + @NDERMARRJEKOD +'''  '

	  IF (CONVERT(datetime, @DTFUNDITLEXUAR) = @DATEMINIMALE)
	SET @SHPREHJE3 += ' AND T_ARTIKULLI.IDSTATUSDOK=1 '

		IF(@PERDORUES <> '')
		begin
	  SET @SHPREHJE2 = '   UNION 

	 SELECT T_ARTIKULLI.IDARTIKULLI, KODARTIKULLI, PERSHKRIMARTIKULLI, PERSHKRIMIANGARTIKULLI,case when T_KODBARI.[NJESIA] = 1 then NJESI1.KODNJESIA else NJESI2.KODNJESIA end AS KODNJESIA,
	 T_KODBARI.IDKODBARI, T_KODBARI.PERSHKRIMI as BARKODI, ISNULL(CASE WHEN T_ARTIKULLI.DTMODIFIKIMI IS NULL THEN T_ARTIKULLI.DTKRIJIMI ELSE T_ARTIKULLI.DTMODIFIKIMI END, ''' +  @DTFUNDITLEXUAR + ''') as DTMODIFIKIMI
		FROM T_ARTIKULLI
	  inner join T_KODBARI on T_ARTIKULLI.IDARTIKULLI = T_KODBARI.[IDARTIKULLI]
		  INNER JOIN T_NDERMARJE ON T_NDERMARJE.IDNDERMARJE =  T_ARTIKULLI.IDNDERMARJE
		  LEFT OUTER JOIN T_NJESIARTIKULLI AS NJESI1 ON T_ARTIKULLI.NJESI1ARTIKULLI = NJESI1.IDNJESIA
		  LEFT OUTER JOIN T_NJESIARTIKULLI AS NJESI2 ON T_ARTIKULLI.NJESI2ARTIKULLI = NJESI2.IDNJESIA		 
		LEFT OUTER JOIN  T_LIDHJEAUTORIZIM ON T_LIDHJEAUTORIZIM.IDLIDHESE=T_ARTIKULLI.IDARTIKULLI
		LEFT OUTER JOIN T_AUTORIZIMKOKA ON T_AUTORIZIMKOKA.IDAUTORIZIMEKOKA=T_LIDHJEAUTORIZIM.IDAUTORIZIMEKOKA
		WHERE '
		SET @SHPREHJE4='  ISNULL(CASE WHEN ISNULL(CASE WHEN T_ARTIKULLI.DTMODIFIKIMI IS NULL THEN T_ARTIKULLI.DTKRIJIMI ELSE T_ARTIKULLI.DTMODIFIKIMI END, ''01/01/1920'')>ISNULL(CASE WHEN								T_AUTORIZIMKOKA.DTMODIFIKIMI IS	NULL THEN T_AUTORIZIMKOKA.DTKRIJIMI ELSE T_AUTORIZIMKOKA.DTMODIFIKIMI END, ''01/01/1920'') 
				THEN 
			ISNULL(CASE WHEN T_ARTIKULLI.DTMODIFIKIMI IS NULL THEN T_ARTIKULLI.DTKRIJIMI ELSE T_ARTIKULLI.DTMODIFIKIMI END, ''01/01/1920'')
			ELSE ISNULL(CASE WHEN T_AUTORIZIMKOKA.DTMODIFIKIMI IS NULL THEN T_AUTORIZIMKOKA.DTKRIJIMI ELSE T_AUTORIZIMKOKA.DTMODIFIKIMI END, ''01/01/1920'') END,''1/1/1900'') > ''' +								@DTFUNDITLEXUAR + ''' and LLOJIART = 0 AND ISHITSHEM = 1 
	 '+ @JOAUTORIZIM +'  AND NDERMARJEKODI = ''' + @NDERMARRJEKOD +'''  AND T_NDERMARJE.IDSTATUSDOK = 1 ' 
	 end
  ELSE
  begin
	  SET @SHPREHJE2=' '
	  SET @SHPREHJE4='  '
	  end
	


  EXEC  (@SHPREHJE1 + @SHPREHJE3+ @SHPREHJE2   + @SHPREHJE4)
  PRINT (@SHPREHJE1) 
  PRINT (@SHPREHJE3)
  PRINT (@SHPREHJE2) 
  PRINT (@SHPREHJE4)
  
  end
GO
IF OBJECT_ID(N'dbo.prc_Integrim_lexoDegaAdmPasDatesSeFundit') IS NOT NULL DROP PROCEDURE [dbo].[prc_Integrim_lexoDegaAdmPasDatesSeFundit];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROCEDURE [dbo].[prc_Integrim_lexoDegaAdmPasDatesSeFundit] (
	@NRSEL AS VARCHAR(MAX),
	@NRCHUNK AS VARCHAR(MAX),
	@DTFUNDITLEXUAR VARCHAR(MAX),
	@NDERMARRJEKOD T_KOD_VAR,
	@PERDORUES T_KOD_VAR
)
AS
BEGIN

DECLARE @SHPREHJE AS VARCHAR(8000)
DECLARE @SHPREHJE2 AS VARCHAR(8000)
DECLARE @SHPREHJE3 AS VARCHAR(8000)
DECLARE @SHPREHJE4 AS VARCHAR(8000)

SET @SHPREHJE = '
SELECT	IDDEGEADMINISTRATIVE ID, KODI, PERSHKRIMI, ADRESA, AKTIV, DATEREGJISTRIMI, KODKONFIGAMBJENTE, IDSTATUSDOK, DTKRIJIMI, DTMODIFIKIMI, QENDRA_KOSTOS, SKEMAQENDRAKOSTO, LLOJQENDRE
FROM	(	SELECT	IDDEGEADMINISTRATIVE, KODI, PERSHKRIMI, ADRESA, AKTIV, DATEREGJISTRIMI, KODKONFIGAMBJENTE, IDSTATUSDOK, DTKRIJIMI, DTMODIFIKIMI, 
					QENDRA_KOSTOS, SKEMAQENDRAKOSTO, LLOJQENDRE,  ROW_NUMBER() OVER (ORDER BY DTMODIFIKIMI, IDDEGEADMINISTRATIVE) AS NR_RRESHTI
			FROM	(	SELECT	IDDEGEADMINISTRATIVE, T_DEGEADMINISTRATIVE.KODI, T_DEGEADMINISTRATIVE.PERSHKRIMI, ADRESA, T_DEGEADMINISTRATIVE.AKTIV, DATEREGJISTRIMI, KODKONFIGAMBJENTE, T_DEGEADMINISTRATIVE.IDSTATUSDOK, 
								T_DEGEADMINISTRATIVE.DTKRIJIMI, T_DEGEADMINISTRATIVE.DTMODIFIKIMI, T_QENDRAKOSTO.KODI QENDRA_KOSTOS, T_KOKASKEMAQK.KODI SKEMAQENDRAKOSTO, LLOJQENDRE 
						FROM	T_DEGEADMINISTRATIVE
								INNER JOIN T_NDERMARJE ON T_NDERMARJE.IDNDERMARJE =  T_DEGEADMINISTRATIVE.IDNDERMARJE
								LEFT OUTER JOIN T_KOKASKEMAQK ON T_DEGEADMINISTRATIVE.IDSKEMAQENDRAKOSTO = T_KOKASKEMAQK.IDKOKA AND T_KOKASKEMAQK.IDSTATUSDOK = 1
								LEFT OUTER JOIN T_KONFIGAMBJENTE ON T_DEGEADMINISTRATIVE.IDKONFIG = T_KONFIGAMBJENTE.IDKONFIGAMBJENTE AND T_KONFIGAMBJENTE.IDSTATUSDOK =1
								LEFT OUTER JOIN T_QENDRAKOSTO ON T_DEGEADMINISTRATIVE.QENDRA_KOSTOS = T_QENDRAKOSTO.ID and T_QENDRAKOSTO.IDSTATUSDOK = 1
						WHERE	ISNULL(CASE WHEN T_DEGEADMINISTRATIVE.DTMODIFIKIMI IS NULL THEN T_DEGEADMINISTRATIVE.DTKRIJIMI ELSE T_DEGEADMINISTRATIVE.DTMODIFIKIMI END, ''01/01/1920'') >  ''' +  @DTFUNDITLEXUAR  + ''' 
								AND NDERMARJEKODI = ''' + @NDERMARRJEKOD + ''' AND T_NDERMARJE.IDSTATUSDOK = 1 
								AND T_DEGEADMINISTRATIVE.AKTIV = 1 
					 ) AS TRUPI 
		 ) AS CHUNK '
SET @SHPREHJE2 = ' WHERE  NR_RRESHTI BETWEEN (' + @NRSEL + ' * ' + @NRCHUNK + ' - ' + @NRSEL + ' + 1) AND (' + @NRSEL + ' * ' + @NRCHUNK + ') '	
SET @SHPREHJE3 = 'ORDER BY DTMODIFIKIMI'


IF (@NRSEL > 0 AND  @NRCHUNK > 0)
BEGIN
  EXEC (@SHPREHJE + @SHPREHJE2 + @SHPREHJE3 )
  PRINT (@SHPREHJE + @SHPREHJE2 + @SHPREHJE3 )
END
ELSE
BEGIN 
  EXEC (@SHPREHJE + @SHPREHJE3)
  PRINT (@SHPREHJE + @SHPREHJE3)
END 
END
GO
IF OBJECT_ID(N'dbo.prc_Integrim_lexoDokMagazineUDTePaKonvertuaraPasDatesSeFundit') IS NOT NULL DROP PROCEDURE [dbo].[prc_Integrim_lexoDokMagazineUDTePaKonvertuaraPasDatesSeFundit];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROCEDURE [dbo].[prc_Integrim_lexoDokMagazineUDTePaKonvertuaraPasDatesSeFundit] (	
	@NDERMARRJEKOD T_KOD_VAR,
	@FORMATIMPORTI T_KOD_VAR
)
AS
BEGIN
	
declare @tableNameTrupi nvarchar(100)
Set @tableNameTrupi=(select EMERTABELETRUPI from T_KONFIGIMPORTI where EMER=@FORMATIMPORTI AND IDNDERMARJE=(SELECT IDNDERMARJE FROM T_NDERMARJE WHERE NDERMARJEKODI=@NDERMARRJEKOD) AND IDSTATUSDOK=1)
declare @tableNameKoka nvarchar(100)
Set @tableNameKoka=(select EMERTABELEKOKA from T_KONFIGIMPORTI where EMER=@FORMATIMPORTI AND IDNDERMARJE=(SELECT IDNDERMARJE FROM T_NDERMARJE WHERE NDERMARJEKODI=@NDERMARRJEKOD) AND IDSTATUSDOK=1)

Declare @sqlQuery nvarchar(max)
Declare @sqlQuery1 nvarchar(max)
Declare @sqlQuery2 nvarchar(max)
Declare @sqlQuery3 nvarchar(max)
Declare @sqlQuery4 nvarchar(max)

------------------------------------------ MAPPING PER TE MARRE EMERTIMET E ZGJEDHURA NGA PERDORUESI-------------------------------------------------------------------------
DECLARE @IDKOKAMAGAZINA VARCHAR(100)
DECLARE @KODIARTIKULLIT VARCHAR(100)
DECLARE @IDTRUPIKONVERTIMITUD VARCHAR(100)

SET @IDKOKAMAGAZINA= (
SELECT a.EMERTIMIPERDORUESI
FROM
(
SELECT ISNULL(T_KONTROLLEGRIDA.EMERIMPORTI, T_KONTROLLE.EMERIMPORTI) AS EMERTIMIDB, T_TRUPIFORMATIMPORTI.EMERIMPORTI AS EMERTIMIPERDORUESI, VLERADEFAULT 
FROM T_TRUPIFORMATIMPORTI 
LEFT OUTER JOIN T_KONTROLLEGRIDA ON T_TRUPIFORMATIMPORTI.IDKONTROLL = T_KONTROLLEGRIDA.ID AND T_TRUPIFORMATIMPORTI.TIPI = 2 AND SHFAQIMPORTI = 1
LEFT OUTER JOIN T_KONTROLLE ON T_TRUPIFORMATIMPORTI.IDKONTROLL = T_KONTROLLE.IDKONTROLL AND T_TRUPIFORMATIMPORTI.TIPI = 1 AND T_KONTROLLE.SHFAQIMPORTI = 1
AND ISNULL(T_KONTROLLEGRIDA.EMERIMPORTI, T_KONTROLLE.EMERIMPORTI) IS NOT NULL 
where IDKOKA=(select FORMATI FROM T_KONFIGIMPORTI where emer=@FORMATIMPORTI AND IDNDERMARJE=(SELECT IDNDERMARJE FROM T_NDERMARJE WHERE NDERMARJEKODI=@NDERMARRJEKOD) AND IDSTATUSDOK=1)
)a where a.EMERTIMIDB='Id Koka Magazina'
)

SET @KODIARTIKULLIT= (
SELECT a.EMERTIMIPERDORUESI
FROM
(
SELECT ISNULL(T_KONTROLLEGRIDA.EMERIMPORTI, T_KONTROLLE.EMERIMPORTI) AS EMERTIMIDB, T_TRUPIFORMATIMPORTI.EMERIMPORTI AS EMERTIMIPERDORUESI, VLERADEFAULT 
FROM T_TRUPIFORMATIMPORTI 
LEFT OUTER JOIN T_KONTROLLEGRIDA ON T_TRUPIFORMATIMPORTI.IDKONTROLL = T_KONTROLLEGRIDA.ID AND T_TRUPIFORMATIMPORTI.TIPI = 2 AND SHFAQIMPORTI = 1
LEFT OUTER JOIN T_KONTROLLE ON T_TRUPIFORMATIMPORTI.IDKONTROLL = T_KONTROLLE.IDKONTROLL AND T_TRUPIFORMATIMPORTI.TIPI = 1 AND T_KONTROLLE.SHFAQIMPORTI = 1
AND ISNULL(T_KONTROLLEGRIDA.EMERIMPORTI, T_KONTROLLE.EMERIMPORTI) IS NOT NULL 
where IDKOKA=(select FORMATI FROM T_KONFIGIMPORTI where emer=@FORMATIMPORTI AND IDNDERMARJE=(SELECT IDNDERMARJE FROM T_NDERMARJE WHERE NDERMARJEKODI=@NDERMARRJEKOD) AND IDSTATUSDOK=1)
)a where a.EMERTIMIDB='Kodi i Artikullit'
)

SET @IDTRUPIKONVERTIMITUD= (
SELECT a.EMERTIMIPERDORUESI
FROM
(
SELECT ISNULL(T_KONTROLLEGRIDA.EMERIMPORTI, T_KONTROLLE.EMERIMPORTI) AS EMERTIMIDB, T_TRUPIFORMATIMPORTI.EMERIMPORTI AS EMERTIMIPERDORUESI, VLERADEFAULT 
FROM T_TRUPIFORMATIMPORTI 
LEFT OUTER JOIN T_KONTROLLEGRIDA ON T_TRUPIFORMATIMPORTI.IDKONTROLL = T_KONTROLLEGRIDA.ID AND T_TRUPIFORMATIMPORTI.TIPI = 2 AND SHFAQIMPORTI = 1
LEFT OUTER JOIN T_KONTROLLE ON T_TRUPIFORMATIMPORTI.IDKONTROLL = T_KONTROLLE.IDKONTROLL AND T_TRUPIFORMATIMPORTI.TIPI = 1 AND T_KONTROLLE.SHFAQIMPORTI = 1
AND ISNULL(T_KONTROLLEGRIDA.EMERIMPORTI, T_KONTROLLE.EMERIMPORTI) IS NOT NULL 
where IDKOKA=(select FORMATI FROM T_KONFIGIMPORTI where emer=@FORMATIMPORTI AND IDNDERMARJE=(SELECT IDNDERMARJE FROM T_NDERMARJE WHERE NDERMARJEKODI=@NDERMARRJEKOD) AND IDSTATUSDOK=1)
)a where a.EMERTIMIDB='IdTrupiKonvertimUD'
)


----------------------------------------------------------------FUND MARRJA E EMERTIMEVE TE ZGJEDHURA NGA PERDORUESI-----------------------------------------------------
declare @idndermarje varchar(100)
set @idndermarje =(select idndermarje from T_NDERMARJE where T_NDERMARJE.NDERMARJEKODI=@NDERMARRJEKOD)
Set @sqlQuery='
DECLARE @udkonvertuar AS TABLE (IdKokaMagazina INT, IDKOKAMAGAZINAkonv INT, Nenkategoria VARCHAR(100), [Lloj Dokumenti] VARCHAR(100), [Klient/Furnitori] varchar(100),EmertimiKF varchar(100),
[Nr Dokumenti] varchar(100), [Kod Ndermarrje] varchar(100), [Date Dokumenti] datetime, Shenime varchar(max), Magazinieri varchar(100), Pershkrimi varchar(max), 
Adresa varchar(max), Perdoruesi int, 
IdRreshtiMagazina int, [Kodi i Artikullit] varchar(max),[PershkrimArtikull] VARCHAR(max), Njesia varchar(max), Sasia float, Cmimi float, Vlefta float, Magazina varchar(max),
 [Koeficenti] float,  ngjyra varchar(100), ngjyra1 varchar(100), sasiakonvertuar float, IDTRUPIMAGAZINA int,idkonvmag int,idkonvimport int, IDSTATUSDOK int, MAGDESTINACION VARCHAR(max))--zerat qe do i perdorim si prind
INSERT INTO @udkonvertuar
SELECT distinct T_KOKAMAGAZINA.IDKOKAMAGAZINA AS [Id Koka Magazina], trupikonvertuar.IDKOKAMAGAZINA, T_NIVELREGJISTRIMI.KODI AS Nenkategoria, T_KONFIGAMBJENTE.KODKONFIGAMBJENTE AS [llojDokumenti], T_KLIENTFURNITOR.KODKLIENTFURNITOR AS [klientFurnitori],T_KLIENTFURNITOR.EMERTIMIKF AS [emertimiKF], T_KOKAMAGAZINA.NRDOK AS [nrDokumenti], '''+@NDERMARRJEKOD+''' AS [kodNdermarrje], T_KOKAMAGAZINA.DTDOK AS [dateDokumenti], 
T_KOKAMAGAZINA.SHENIME AS shenime, T_KOKAMAGAZINA.MAGAZINIERI as Magazinieri, T_KOKAMAGAZINA.PERSHKRIMI as Pershkrimi, T_KOKAMAGAZINA.ADRESA as Adresa, T_KOKAMAGAZINA.IDPERDORUESI as Perdoruesi,
	dbo.T_TRUPIMAGAZINA.IDTRUPIMAGAZINA AS IdRreshtiMagazina, T_ARTIKULLI.KODARTIKULLI AS [kodiArtikullit], T_ARTIKULLI.PERSHKRIMARTIKULLI AS [PershkrimArtikull], dbo.T_NJESIARTIKULLI.KODNJESIA AS Njesia, dbo.T_TRUPIMAGAZINA.SASIA AS Sasia, dbo.T_TRUPIMAGAZINA.CMIMI AS Cmimi,	 dbo.T_TRUPIMAGAZINA.VLEFTA AS vlefta, dbo.T_NJESIADMINISTRATIVE.KODI AS Magazina, T_TRUPIMAGAZINA.KOEFICENTI as [koeficenti],
	CASE WHEN ISNULL(ngjyra.NR, 0)=0 THEN ''gri'' else ''kuqe'' end as ngjyra, 
	CASE WHEN ISNULL(ngjyra1.NR, 0)=0 THEN ''gri'' else ''kuqe'' end as ngjyra1, '
 Set @sqlQuery1='
 
	trupikonvertuar.SASIA sasiakonvertuar, T_TRUPIMAGAZINA.IDTRUPIMAGAZINA, trupikonvertuar.IDTRUPIKONVERTIMUD idkonvmag, 0 idkonvimport , T_KOKAMAGAZINA.IDSTATUSDOK,njesigjen.kodi magdestinacion
	FROM T_KOKAMAGAZINA	
	INNER JOIN T_TRUPIMAGAZINA ON T_KOKAMAGAZINA.IDKOKAMAGAZINA = T_TRUPIMAGAZINA.IDKOKAMAGAZINA
	left outer join (select sasia,idtrupikonvertimud,trupikonvertuar.idkokamagazina from T_TRUPIMAGAZINA trupikonvertuar inner join T_KOKAMAGAZINA kokakonvertuar on kokakonvertuar.IDKOKAMAGAZINA = trupikonvertuar.IDKOKAMAGAZINA and kokakonvertuar.IDSTATUSDOK = 1 and IDNDERM='+@idndermarje+')as trupikonvertuar on  T_TRUPIMAGAZINA.IDTRUPIMAGAZINA  = trupikonvertuar.IDTRUPIKONVERTIMUD 		
		INNER JOIN T_NIVELREGJISTRIMI ON T_KOKAMAGAZINA.IDNIVEL=T_NIVELREGJISTRIMI.IDNIVEL
		INNER JOIN T_KONFIGAMBJENTE ON T_KOKAMAGAZINA.IDKONFIGAMBJENTE=T_KONFIGAMBJENTE.IDKONFIGAMBJENTE
		LEFT OUTER JOIN T_KLIENTFURNITOR ON T_KOKAMAGAZINA.IDKLIENTFURNITOR=T_KLIENTFURNITOR.IDKLIENTFURNITOR
		LEFT OUTER JOIN T_DEGEADMINISTRATIVE ON T_KOKAMAGAZINA.IDDEGEADMINISTRATIVE=T_DEGEADMINISTRATIVE.IDDEGEADMINISTRATIVE
		LEFT OUTER JOIN T_ARTIKULLI ON T_TRUPIMAGAZINA.IDARTIKULL=T_ARTIKULLI.IDARTIKULLI
		LEFT OUTER JOIN T_NJESIARTIKULLI ON T_TRUPIMAGAZINA.IDNJESIA=T_NJESIARTIKULLI.IDNJESIA
		LEFT OUTER JOIN T_NJESIADMINISTRATIVE ON T_NJESIADMINISTRATIVE.IDNJESIADM=T_TRUPIMAGAZINA.IDMAG
		LEFT OUTER JOIN T_NDERMARJE ON T_KOKAMAGAZINA.IDNDERM=T_NDERMARJE.IDNDERMARJE 

		LEFT JOIN (
			SELECT kon.IDKOKAMAGAZINA, COUNT (*) as nr
			FROM  T_TRUPIMAGAZINA t 
				INNER JOIN dbo.T_KOKAMAGAZINA k ON t.IDKOKAMAGAZINA = k.IDKOKAMAGAZINA and T.IDSTATUSDOK<>2 
				INNER JOIN dbo.T_TRUPIMAGAZINA kon ON t. idtrupikonvertimUD=kon.IDTRUPIMAGAZINA
			GROUP BY kon.IDKOKAMAGAZINA
		) AS ngjyra on ngjyra.IDKOKAMAGAZINA=T_KOKAMAGAZINA.IDKOKAMAGAZINA

		LEFT JOIN (
			SELECT kon.IDKOKAMAGAZINA, COUNT (*) AS NR
			FROM  '+@tableNameTrupi+' t
					INNER JOIN dbo.'+@tableNameKoka+' k ON t.['+@IDKOKAMAGAZINA+'] = k.['+@IDKOKAMAGAZINA+'] and k.STATUSIMPORTI = 0 
					INNER JOIN dbo.T_TRUPIMAGAZINA kon ON t.['+@IDTRUPIKONVERTIMITUD+']=kon.IDTRUPIMAGAZINA
			GROUP BY kon.IDKOKAMAGAZINA 
		) AS ngjyra1 on ngjyra1.IDKOKAMAGAZINA=T_KOKAMAGAZINA.IDKOKAMAGAZINA
		left outer JOIN	T_KOKAMAGAZINA maggjeneruar on maggjeneruar.IDGJENERUES = T_KOKAMAGAZINA.IDKOKAMAGAZINA
		LEFT OUTER JOIN T_NJESIADMINISTRATIVE njesigjen ON njesigjen.IDNJESIADM=maggjeneruar.IDMAG
		'
 Set @sqlQuery2='WHERE 
	T_KOKAMAGAZINA.IDNDERM='+@idndermarje+'  AND 
	T_KOKAMAGAZINA.IDSTATUSDOK=1 	and T_NIVELREGJISTRIMI.KODI = ''ud''
	
	UNION ALL
	
	SELECT  T_KOKAMAGAZINA.IDKOKAMAGAZINA AS [Id Koka Magazina], Id IDKOKAMAGAZINA, T_NIVELREGJISTRIMI.KODI AS Nenkategoria, T_KONFIGAMBJENTE.KODKONFIGAMBJENTE AS [llojDokumenti], T_KLIENTFURNITOR.KODKLIENTFURNITOR AS [klientFurnitori],T_KLIENTFURNITOR.EMERTIMIKF AS [emertimiKF], T_KOKAMAGAZINA.NRDOK AS [nrDokumenti], '''+@NDERMARRJEKOD+''' AS [kodNdermarrje], T_KOKAMAGAZINA.DTDOK AS [dateDokumenti], T_KOKAMAGAZINA.SHENIME AS shenime, T_KOKAMAGAZINA.MAGAZINIERI as Magazinieri, T_KOKAMAGAZINA.PERSHKRIMI as Pershkrimi, T_KOKAMAGAZINA.ADRESA as Adresa, T_KOKAMAGAZINA.IDPERDORUESI as Perdoruesi, dbo.T_TRUPIMAGAZINA.IDTRUPIMAGAZINA AS IdRreshtiMagazina, T_ARTIKULLI.KODARTIKULLI AS [kodiArtikullit], T_ARTIKULLI.PERSHKRIMARTIKULLI AS [PershkrimArtikull], dbo.T_NJESIARTIKULLI.KODNJESIA AS Njesia, dbo.T_TRUPIMAGAZINA.SASIA AS Sasia, dbo.T_TRUPIMAGAZINA.CMIMI AS Cmimi,	dbo.T_TRUPIMAGAZINA.VLEFTA AS vlefta, dbo.T_NJESIADMINISTRATIVE.KODI AS Magazina, T_TRUPIMAGAZINA.KOEFICENTI as [koeficenti],
	CASE WHEN ISNULL(ngjyra.NR, 0)=0 THEN ''gri'' else ''kuqe'' end as ngjyra,
	CASE WHEN ISNULL(ngjyra1.NR, 0)=0 THEN ''gri''  else ''kuqe'' end as ngjyra1, '
 Set @sqlQuery3='

	'+@tableNameTrupi+'.Sasia sasiakonvertuar, T_TRUPIMAGAZINA.IDTRUPIMAGAZINA,0 idkonvmag, '+@tableNameTrupi+'.['+@IDTRUPIKONVERTIMITUD+'] idkonvimport, T_KOKAMAGAZINA.IDSTATUSDOK,njesigjen.kodi magdestinacion
	FROM T_KOKAMAGAZINA	
	INNER JOIN T_TRUPIMAGAZINA ON T_KOKAMAGAZINA.IDKOKAMAGAZINA = T_TRUPIMAGAZINA.IDKOKAMAGAZINA

left outer join	(select '+@tableNameTrupi+'.['+@IDTRUPIKONVERTIMITUD+'],'+@tableNameTrupi+'.Sasia,'+@tableNameKoka+'.[IDIMPORTSHITJE] as id from  '+@tableNameTrupi+' 
		inner join '+@tableNameKoka+' on '+@tableNameKoka+'.['+@IDKOKAMAGAZINA+'] = '+@tableNameTrupi+'.['+@IDKOKAMAGAZINA+'] and  '+@tableNameKoka+'.STATUSIMPORTI = 0) '+@tableNameTrupi+' on '+@tableNameTrupi+'.['+@IDTRUPIKONVERTIMITUD+'] = T_TRUPIMAGAZINA.IDTRUPIMAGAZINA

		
		INNER JOIN T_NIVELREGJISTRIMI ON T_KOKAMAGAZINA.IDNIVEL=T_NIVELREGJISTRIMI.IDNIVEL
		INNER JOIN T_KONFIGAMBJENTE ON T_KOKAMAGAZINA.IDKONFIGAMBJENTE=T_KONFIGAMBJENTE.IDKONFIGAMBJENTE
		LEFT OUTER JOIN T_KLIENTFURNITOR ON T_KOKAMAGAZINA.IDKLIENTFURNITOR=T_KLIENTFURNITOR.IDKLIENTFURNITOR
		LEFT OUTER JOIN T_DEGEADMINISTRATIVE ON T_KOKAMAGAZINA.IDDEGEADMINISTRATIVE=T_DEGEADMINISTRATIVE.IDDEGEADMINISTRATIVE
		LEFT OUTER JOIN T_ARTIKULLI ON T_TRUPIMAGAZINA.IDARTIKULL=T_ARTIKULLI.IDARTIKULLI
		LEFT OUTER JOIN T_NJESIARTIKULLI ON T_TRUPIMAGAZINA.IDNJESIA=T_NJESIARTIKULLI.IDNJESIA
		LEFT OUTER JOIN T_NJESIADMINISTRATIVE ON T_NJESIADMINISTRATIVE.IDNJESIADM=T_TRUPIMAGAZINA.IDMAG
		LEFT OUTER JOIN T_NDERMARJE ON T_KOKAMAGAZINA.IDNDERM=T_NDERMARJE.IDNDERMARJE 
		LEFT JOIN (
			SELECT kon.IDKOKAMAGAZINA, COUNT (*) as nr
			FROM  T_TRUPIMAGAZINA t 
				INNER JOIN dbo.T_KOKAMAGAZINA k ON t.IDKOKAMAGAZINA = k.IDKOKAMAGAZINA and T.IDSTATUSDOK<>2 
				INNER JOIN dbo.T_TRUPIMAGAZINA kon ON t. idtrupikonvertimUD=kon.IDTRUPIMAGAZINA
			GROUP BY kon.IDKOKAMAGAZINA
		) AS ngjyra on ngjyra.IDKOKAMAGAZINA=T_KOKAMAGAZINA.IDKOKAMAGAZINA

		LEFT JOIN (
			SELECT kon.IDKOKAMAGAZINA, COUNT (*) AS NR
			FROM  '+@tableNameTrupi+' t
					INNER JOIN dbo.'+@tableNameKoka+' k ON t.['+@IDKOKAMAGAZINA+'] = k.['+@IDKOKAMAGAZINA+'] and k.STATUSIMPORTI = 0 
					INNER JOIN dbo.T_TRUPIMAGAZINA kon ON t.['+@IDTRUPIKONVERTIMITUD+']=kon.IDTRUPIMAGAZINA
			GROUP BY kon.IDKOKAMAGAZINA 
		) AS ngjyra1 on ngjyra1.IDKOKAMAGAZINA=T_KOKAMAGAZINA.IDKOKAMAGAZINA
		left outer JOIN	T_KOKAMAGAZINA maggjeneruar on maggjeneruar.IDGJENERUES = T_KOKAMAGAZINA.IDKOKAMAGAZINA
		LEFT OUTER JOIN T_NJESIADMINISTRATIVE njesigjen ON njesigjen.IDNJESIADM=maggjeneruar.IDMAG
		'
 Set @sqlQuery4='WHERE 
	T_KOKAMAGAZINA.IDNDERM='+@idndermarje+'  AND 
	T_KOKAMAGAZINA.IDSTATUSDOK=1 	and T_NIVELREGJISTRIMI.KODI = ''ud''
select 	ID_DOKIMPORT,ID_DOKIMPORTKOKA,NENKATEGORIA,LLOJIDOKUMENTIT,KLIENTFURNITOR,EMERTIMIKF,NRDOK,NDERMARRJEKOD,DATEDOK,SHENIME,MAGAZINIERI,PERSHKRIMI,Adresa,KRIJUESI,IDRRESHTIMAGAZINA,KODIARTIKULLIT,NJESIA,SasiaFillestare,CMIMI,VLEFTA,
MAGAZINA,Koeficenti,SASIA,NRKONVERTIMESH,PERSHKRIMARTIKULL, IDSTATUSDOK,MAGDESTINACION from
(
 select 
  a.IdKokaMagazina ID_DOKIMPORT, a.IdKokaMagazina ID_DOKIMPORTKOKA, a.Nenkategoria NENKATEGORIA, a.[Lloj Dokumenti] LLOJIDOKUMENTIT, a.[Klient/Furnitori] KLIENTFURNITOR,[emertimiKF] EMERTIMIKF, a.[Nr Dokumenti] NRDOK, a.[Kod Ndermarrje] NDERMARRJEKOD,
   a.[Date Dokumenti] DATEDOK, a.Shenime SHENIME, a.Magazinieri MAGAZINIERI, a.Pershkrimi PERSHKRIMI, a.Adresa , a.Perdoruesi KRIJUESI, a.IdRreshtiMagazina IDRRESHTIMAGAZINA,
  a.[Kodi i Artikullit] KODIARTIKULLIT, a.Njesia NJESIA, (isnull(a.Sasia,0)) SasiaFillestare, a.Cmimi CMIMI, a.Vlefta VLEFTA, a.Magazina MAGAZINA, a.Koeficenti, isnull(a.Sasia,0)-isnull(sum(a.sasiakonvertuar),0) as SASIA,  case when a.ngjyra = ''gri'' and a.ngjyra1= ''gri''  then 0 else  (select count(distinct IDKOKAMAGAZINAkonv) from @udkonvertuar where IdKokaMagazina=a.IdKokaMagazina and IDKOKAMAGAZINAkonv is not null)  end as NRKONVERTIMESH, [PershkrimArtikull] as PERSHKRIMARTIKULL
 ,--case when a.idkonvmag is not null then null else a.idkonvimport end as idkonvimport,a.idkonvmag, 
 a.ngjyra as NGJYRA, A.ngjyra1 AS NGJYRA1, IDSTATUSDOK,MAGDESTINACION from
 @udkonvertuar as a
-- left outer join (select a.IdKokaMagazina [Id Koka Magazina], a.[Nr Dokumenti], a.[Kod Ndermarrje], a.[Date Dokumenti], a.IdRreshtiMagazina, a.[Kodi i Artikullit], a.Njesia, (isnull(a.Sasia,0)) Sasia,  a.Magazina, 
--a.ngjyra, a.ngjyra1, count (IDKOKAMAGAZINA) NRKONVERTIMESH
--from
-- @udkonvertuar as a
--group by a.IdKokaMagazina,a.Nenkategoria, a.[Lloj Dokumenti], a.[Klient/Furnitori], a.[Nr Dokumenti], a.[Kod Ndermarrje], a.[Date Dokumenti], a.Shenime, a.Magazinieri, a.Pershkrimi, a.Adresa, 
--			a.Perdoruesi, a.IdRreshtiMagazina, a.[Kodi i Artikullit], a.Njesia, Sasia, a.Cmimi, a.Vlefta, a.Magazina, a.koeficenti, a.ngjyra,a.ngjyra1) as b on a.IdKokaMagazina = b.[Id Koka Magazina] and a.IdRreshtiMagazina = b.IdRreshtiMagazina
 group by IdKokaMagazina , IdKokaMagazina , a.Nenkategoria , a.[Lloj Dokumenti] , a.[Klient/Furnitori] , a.[Nr Dokumenti] , a.[Kod Ndermarrje] ,
   a.[Date Dokumenti], a.Shenime , a.Magazinieri , a.Pershkrimi , a.Adresa  , a.IdRreshtiMagazina ,
  a.[Kodi i Artikullit], a.NJESIA, a.Sasia, a.CMIMI, a.VLEFTA, a.MAGAZINA, a.Koeficenti, EMERTIMIKF,
 -- b.SASIA,  NRKONVERTIMESH,
    PERSHKRIMARTIKULL, Perdoruesi
-- , idkonvimport,a.idkonvmag
 , a.ngjyra, a.ngjyra1, a.IDSTATUSDOK,a.MAGDESTINACION) as a 
where sasia>0 -- ((a.ngjyra != ''kuqe'' ))--and (a.ngjyra1 = ''gri'' and idkonvimport is null)) 
--or  ((a.ngjyra1 != ''kuqe''))-- and (a.ngjyra = ''gri'' and idkonvmag is null)) 
 '
	

print (@sqlQuery)
print (@sqlQuery1)
print (@sqlQuery2)
print (@sqlQuery3)
print (@sqlQuery4)
Exec (@sqlQuery+@sqlQuery1+@sqlQuery2+@sqlQuery3+@sqlQuery4)
	

END
GO
IF OBJECT_ID(N'dbo.prc_Integrim_lexoDokMagazineUHTePaKonvertuaraPasDatesSeFundit') IS NOT NULL DROP PROCEDURE [dbo].[prc_Integrim_lexoDokMagazineUHTePaKonvertuaraPasDatesSeFundit];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROCEDURE [dbo].[prc_Integrim_lexoDokMagazineUHTePaKonvertuaraPasDatesSeFundit] (	
	@NDERMARRJEKOD T_KOD_VAR,
	@FORMATIMPORTI T_KOD_VAR
)
AS
BEGIN
	
declare @tableNameTrupi nvarchar(100)
Set @tableNameTrupi=(select EMERTABELETRUPI from T_KONFIGIMPORTI where EMER=@FORMATIMPORTI AND IDNDERMARJE=(SELECT IDNDERMARJE FROM T_NDERMARJE WHERE NDERMARJEKODI=@NDERMARRJEKOD) AND IDSTATUSDOK=1)
declare @tableNameKoka nvarchar(100)
Set @tableNameKoka=(select EMERTABELEKOKA from T_KONFIGIMPORTI where EMER=@FORMATIMPORTI AND IDNDERMARJE=(SELECT IDNDERMARJE FROM T_NDERMARJE WHERE NDERMARJEKODI=@NDERMARRJEKOD) AND IDSTATUSDOK=1)

Declare @sqlQuery nvarchar(max)
Declare @sqlQuery1 nvarchar(max)
Declare @sqlQuery2 nvarchar(max)
Declare @sqlQuery3 nvarchar(max)
Declare @sqlQuery4 nvarchar(max)

------------------------------------------ MAPPING PER TE MARRE EMERTIMET E ZGJEDHURA NGA PERDORUESI-------------------------------------------------------------------------
DECLARE @IDKOKAMAGAZINA VARCHAR(100)
DECLARE @KODIARTIKULLIT VARCHAR(100)
DECLARE @IDTRUPIKONVERTIMITUD VARCHAR(100)

SET @IDKOKAMAGAZINA= (
SELECT a.EMERTIMIPERDORUESI
FROM
(
SELECT ISNULL(T_KONTROLLEGRIDA.EMERIMPORTI, T_KONTROLLE.EMERIMPORTI) AS EMERTIMIDB, T_TRUPIFORMATIMPORTI.EMERIMPORTI AS EMERTIMIPERDORUESI, VLERADEFAULT 
FROM T_TRUPIFORMATIMPORTI 
LEFT OUTER JOIN T_KONTROLLEGRIDA ON T_TRUPIFORMATIMPORTI.IDKONTROLL = T_KONTROLLEGRIDA.ID AND T_TRUPIFORMATIMPORTI.TIPI = 2 AND SHFAQIMPORTI = 1
LEFT OUTER JOIN T_KONTROLLE ON T_TRUPIFORMATIMPORTI.IDKONTROLL = T_KONTROLLE.IDKONTROLL AND T_TRUPIFORMATIMPORTI.TIPI = 1 AND T_KONTROLLE.SHFAQIMPORTI = 1
AND ISNULL(T_KONTROLLEGRIDA.EMERIMPORTI, T_KONTROLLE.EMERIMPORTI) IS NOT NULL 
where IDKOKA=(select FORMATI FROM T_KONFIGIMPORTI where emer=@FORMATIMPORTI AND IDNDERMARJE=(SELECT IDNDERMARJE FROM T_NDERMARJE WHERE NDERMARJEKODI=@NDERMARRJEKOD) AND IDSTATUSDOK=1)
)a where a.EMERTIMIDB='Id Koka Magazina'
)
SET @KODIARTIKULLIT= (
SELECT a.EMERTIMIPERDORUESI
FROM
(
SELECT ISNULL(T_KONTROLLEGRIDA.EMERIMPORTI, T_KONTROLLE.EMERIMPORTI) AS EMERTIMIDB, T_TRUPIFORMATIMPORTI.EMERIMPORTI AS EMERTIMIPERDORUESI, VLERADEFAULT 
FROM T_TRUPIFORMATIMPORTI 
LEFT OUTER JOIN T_KONTROLLEGRIDA ON T_TRUPIFORMATIMPORTI.IDKONTROLL = T_KONTROLLEGRIDA.ID AND T_TRUPIFORMATIMPORTI.TIPI = 2 AND SHFAQIMPORTI = 1
LEFT OUTER JOIN T_KONTROLLE ON T_TRUPIFORMATIMPORTI.IDKONTROLL = T_KONTROLLE.IDKONTROLL AND T_TRUPIFORMATIMPORTI.TIPI = 1 AND T_KONTROLLE.SHFAQIMPORTI = 1
AND ISNULL(T_KONTROLLEGRIDA.EMERIMPORTI, T_KONTROLLE.EMERIMPORTI) IS NOT NULL 
where IDKOKA=(select FORMATI FROM T_KONFIGIMPORTI where emer=@FORMATIMPORTI AND IDNDERMARJE=(SELECT IDNDERMARJE FROM T_NDERMARJE WHERE NDERMARJEKODI=@NDERMARRJEKOD) AND IDSTATUSDOK=1)
)a where a.EMERTIMIDB='Kodi i Artikullit'
)
SET @IDTRUPIKONVERTIMITUD= (
SELECT a.EMERTIMIPERDORUESI
FROM
(
SELECT ISNULL(T_KONTROLLEGRIDA.EMERIMPORTI, T_KONTROLLE.EMERIMPORTI) AS EMERTIMIDB, T_TRUPIFORMATIMPORTI.EMERIMPORTI AS EMERTIMIPERDORUESI, VLERADEFAULT 
FROM T_TRUPIFORMATIMPORTI 
LEFT OUTER JOIN T_KONTROLLEGRIDA ON T_TRUPIFORMATIMPORTI.IDKONTROLL = T_KONTROLLEGRIDA.ID AND T_TRUPIFORMATIMPORTI.TIPI = 2 AND SHFAQIMPORTI = 1
LEFT OUTER JOIN T_KONTROLLE ON T_TRUPIFORMATIMPORTI.IDKONTROLL = T_KONTROLLE.IDKONTROLL AND T_TRUPIFORMATIMPORTI.TIPI = 1 AND T_KONTROLLE.SHFAQIMPORTI = 1
AND ISNULL(T_KONTROLLEGRIDA.EMERIMPORTI, T_KONTROLLE.EMERIMPORTI) IS NOT NULL 
where IDKOKA=(select FORMATI FROM T_KONFIGIMPORTI where emer=@FORMATIMPORTI AND IDNDERMARJE=(SELECT IDNDERMARJE FROM T_NDERMARJE WHERE NDERMARJEKODI=@NDERMARRJEKOD) AND IDSTATUSDOK=1)
)a where a.EMERTIMIDB='IdTrupiKonvertimUD'
)

----------------------------------------------------------------FUND MARRJA E EMERTIMEVE TE ZGJEDHURA NGA PERDORUESI-----------------------------------------------------
declare @idndermarje varchar(100)
set @idndermarje =(select idndermarje from T_NDERMARJE where T_NDERMARJE.NDERMARJEKODI=@NDERMARRJEKOD)
Set @sqlQuery='
DECLARE @uhkonvertuar AS TABLE 
	(IdKokaMagazina INT, IDKOKAMAGAZINAkonv INT, Nenkategoria VARCHAR(100), [Lloj Dokumenti] VARCHAR(100), [Klient/Furnitori] varchar(100),EmertimiKF varchar(100),
	[Nr Dokumenti] varchar(100), [Kod Ndermarrje] varchar(100), [Date Dokumenti] datetime, Shenime varchar(max), Magazinieri varchar(100), Pershkrimi varchar(max), 
	Adresa varchar(max), Perdoruesi int, IdRreshtiMagazina int, [Kodi i Artikullit] varchar(max),[PershkrimArtikull] VARCHAR(max), Njesia varchar(max), Sasia float,
	Cmimi float, Vlefta float, Magazina varchar(max), [Koeficenti] float,  ngjyra varchar(100), ngjyra1 varchar(100), sasiakonvertuar float, IDTRUPIMAGAZINA int,
	idkonvmag int,idkonvimport int, IDSTATUSDOK int)--zerat qe do i perdorim si prind

INSERT INTO @uhkonvertuar
-- merr te dhenat nga tabelat e alpha web

SELECT distinct T_KOKAMAGAZINA.IDKOKAMAGAZINA AS [Id Koka Magazina], trupikonvertuar.IDKOKAMAGAZINA, T_NIVELREGJISTRIMI.KODI AS Nenkategoria, T_KONFIGAMBJENTE.KODKONFIGAMBJENTE AS [llojDokumenti], T_KLIENTFURNITOR.KODKLIENTFURNITOR AS [klientFurnitori],T_KLIENTFURNITOR.EMERTIMIKF AS [emertimiKF], T_KOKAMAGAZINA.NRDOK AS [nrDokumenti], '''+@NDERMARRJEKOD+''' AS [kodNdermarrje], T_KOKAMAGAZINA.DTDOK AS [dateDokumenti], 
T_KOKAMAGAZINA.SHENIME AS shenime, T_KOKAMAGAZINA.MAGAZINIERI as Magazinieri, T_KOKAMAGAZINA.PERSHKRIMI as Pershkrimi, T_KOKAMAGAZINA.ADRESA as Adresa, T_KOKAMAGAZINA.IDPERDORUESI as Perdoruesi,
	dbo.T_TRUPIMAGAZINA.IDTRUPIMAGAZINA AS IdRreshtiMagazina, T_ARTIKULLI.KODARTIKULLI AS [kodiArtikullit], T_ARTIKULLI.PERSHKRIMARTIKULLI AS [PershkrimArtikull], dbo.T_NJESIARTIKULLI.KODNJESIA AS Njesia, dbo.T_TRUPIMAGAZINA.SASIA AS Sasia, dbo.T_TRUPIMAGAZINA.CMIMI AS Cmimi,	 dbo.T_TRUPIMAGAZINA.VLEFTA AS vlefta, dbo.T_NJESIADMINISTRATIVE.KODI AS Magazina, T_TRUPIMAGAZINA.KOEFICENTI as [koeficenti],
	CASE WHEN ISNULL(ngjyra.NR, 0)=0 THEN ''gri'' else ''kuqe'' end as ngjyra, 
	CASE WHEN ISNULL(ngjyra1.NR, 0)=0 THEN ''gri'' else ''kuqe'' end as ngjyra1, '
 Set @sqlQuery1='
 
	trupikonvertuar.SASIA sasiakonvertuar, T_TRUPIMAGAZINA.IDTRUPIMAGAZINA, trupikonvertuar.IDTRUPIKONVERTIMUD idkonvmag, 0 idkonvimport , T_KOKAMAGAZINA.IDSTATUSDOK
		FROM T_KOKAMAGAZINA	
		INNER JOIN T_TRUPIMAGAZINA ON T_KOKAMAGAZINA.IDKOKAMAGAZINA = T_TRUPIMAGAZINA.IDKOKAMAGAZINA
		left outer join
				 (select sasia,idtrupikonvertimud,trupikonvertuar.idkokamagazina 
				 from T_TRUPIMAGAZINA trupikonvertuar 
				 inner join T_KOKAMAGAZINA kokakonvertuar on kokakonvertuar.IDKOKAMAGAZINA = trupikonvertuar.IDKOKAMAGAZINA 
				 and kokakonvertuar.IDSTATUSDOK = 1 and IDNDERM='+@idndermarje+'
		)as trupikonvertuar on  T_TRUPIMAGAZINA.IDTRUPIMAGAZINA  = trupikonvertuar.IDTRUPIKONVERTIMUD 		
		INNER JOIN T_NIVELREGJISTRIMI ON T_KOKAMAGAZINA.IDNIVEL=T_NIVELREGJISTRIMI.IDNIVEL
		INNER JOIN T_KONFIGAMBJENTE ON T_KOKAMAGAZINA.IDKONFIGAMBJENTE=T_KONFIGAMBJENTE.IDKONFIGAMBJENTE
		LEFT OUTER JOIN T_KLIENTFURNITOR ON T_KOKAMAGAZINA.IDKLIENTFURNITOR=T_KLIENTFURNITOR.IDKLIENTFURNITOR
		LEFT OUTER JOIN T_DEGEADMINISTRATIVE ON T_KOKAMAGAZINA.IDDEGEADMINISTRATIVE=T_DEGEADMINISTRATIVE.IDDEGEADMINISTRATIVE
		LEFT OUTER JOIN T_ARTIKULLI ON T_TRUPIMAGAZINA.IDARTIKULL=T_ARTIKULLI.IDARTIKULLI
		LEFT OUTER JOIN T_NJESIARTIKULLI ON T_TRUPIMAGAZINA.IDNJESIA=T_NJESIARTIKULLI.IDNJESIA
		LEFT OUTER JOIN T_NJESIADMINISTRATIVE ON T_NJESIADMINISTRATIVE.IDNJESIADM=T_TRUPIMAGAZINA.IDMAG
		LEFT OUTER JOIN T_NDERMARJE ON T_KOKAMAGAZINA.IDNDERM=T_NDERMARJE.IDNDERMARJE 

		LEFT JOIN (
				SELECT kon.IDKOKAMAGAZINA, COUNT (*) as nr
				FROM  T_TRUPIMAGAZINA t 
				INNER JOIN dbo.T_KOKAMAGAZINA k ON t.IDKOKAMAGAZINA = k.IDKOKAMAGAZINA and T.IDSTATUSDOK<>2 
				INNER JOIN dbo.T_TRUPIMAGAZINA kon ON t. idtrupikonvertimUD=kon.IDTRUPIMAGAZINA
			GROUP BY kon.IDKOKAMAGAZINA
		) AS ngjyra on ngjyra.IDKOKAMAGAZINA=T_KOKAMAGAZINA.IDKOKAMAGAZINA

		LEFT JOIN (
			SELECT kon.IDKOKAMAGAZINA, COUNT (*) AS NR
			FROM  '+@tableNameTrupi+' t
					INNER JOIN dbo.'+@tableNameKoka+' k ON t.['+@IDKOKAMAGAZINA+'] = k.['+@IDKOKAMAGAZINA+'] and k.STATUSIMPORTI = 0 
					INNER JOIN dbo.T_TRUPIMAGAZINA kon ON t.['+@IDTRUPIKONVERTIMITUD+']=kon.IDTRUPIMAGAZINA
			GROUP BY kon.IDKOKAMAGAZINA 
		) AS ngjyra1 on ngjyra1.IDKOKAMAGAZINA=T_KOKAMAGAZINA.IDKOKAMAGAZINA'
 Set @sqlQuery2=' WHERE 
	T_KOKAMAGAZINA.IDNDERM='+@idndermarje+'  AND 
	T_KOKAMAGAZINA.IDSTATUSDOK=1 	and T_NIVELREGJISTRIMI.KODI = ''uh''  AND T_KONFIGAMBJENTE.IDKONFIGAMBJENTE NOT IN (
                                        SELECT  IDKONFIGAMBJENTE
                                        FROM    T_KUSHTEMPLATE
                                                INNER JOIN T_KUSHTE ON T_KUSHTEMPLATE.IDKUSHT = T_KUSHTE.IDKUSHT
                                                INNER JOIN T_ALTERNATIVAKUSHTI ON T_KUSHTEMPLATE.VLERA = T_ALTERNATIVAKUSHTI.IDALTERNATIVEKUSHTI
                                        WHERE   T_KUSHTE.KODI = ''V''
                                                AND ALTERNATIVA = ''PO'' )
	
	UNION 
		
	--merr te dhenat nga tabelat temporale
	SELECT  T_KOKAMAGAZINA.IDKOKAMAGAZINA AS [Id Koka Magazina], Id IDKOKAMAGAZINA, T_NIVELREGJISTRIMI.KODI AS Nenkategoria, T_KONFIGAMBJENTE.KODKONFIGAMBJENTE AS [llojDokumenti], T_KLIENTFURNITOR.KODKLIENTFURNITOR AS [klientFurnitori],T_KLIENTFURNITOR.EMERTIMIKF AS [emertimiKF], T_KOKAMAGAZINA.NRDOK AS [nrDokumenti], '''+@NDERMARRJEKOD+''' AS [kodNdermarrje], T_KOKAMAGAZINA.DTDOK AS [dateDokumenti], T_KOKAMAGAZINA.SHENIME AS shenime, T_KOKAMAGAZINA.MAGAZINIERI as Magazinieri, T_KOKAMAGAZINA.PERSHKRIMI as Pershkrimi, T_KOKAMAGAZINA.ADRESA as Adresa, T_KOKAMAGAZINA.IDPERDORUESI as Perdoruesi, dbo.T_TRUPIMAGAZINA.IDTRUPIMAGAZINA AS IdRreshtiMagazina, T_ARTIKULLI.KODARTIKULLI AS [kodiArtikullit], T_ARTIKULLI.PERSHKRIMARTIKULLI AS [PershkrimArtikull], dbo.T_NJESIARTIKULLI.KODNJESIA AS Njesia, dbo.T_TRUPIMAGAZINA.SASIA AS Sasia, dbo.T_TRUPIMAGAZINA.CMIMI AS Cmimi,	dbo.T_TRUPIMAGAZINA.VLEFTA AS vlefta, dbo.T_NJESIADMINISTRATIVE.KODI AS Magazina, T_TRUPIMAGAZINA.KOEFICENTI as [koeficenti],
	CASE WHEN ISNULL(ngjyra.NR, 0)=0 THEN ''gri'' else ''kuqe'' end as ngjyra,
	CASE WHEN ISNULL(ngjyra1.NR, 0)=0 THEN ''gri''  else ''kuqe'' end as ngjyra1, '
 Set @sqlQuery3='

	'+@tableNameTrupi+'.Sasia sasiakonvertuar, T_TRUPIMAGAZINA.IDTRUPIMAGAZINA,0 idkonvmag, '+@tableNameTrupi+'.['+@IDTRUPIKONVERTIMITUD+'] idkonvimport, T_KOKAMAGAZINA.IDSTATUSDOK
	FROM T_KOKAMAGAZINA	
		INNER JOIN T_TRUPIMAGAZINA ON T_KOKAMAGAZINA.IDKOKAMAGAZINA = T_TRUPIMAGAZINA.IDKOKAMAGAZINA
		left outer join	
				(select '+@tableNameTrupi+'.['+@IDTRUPIKONVERTIMITUD+'],'+@tableNameTrupi+'.Sasia,'+@tableNameKoka+'.[IDIMPORTSHITJE] as id 
				from  '+@tableNameTrupi+' 
				inner join '+@tableNameKoka+' on '+@tableNameKoka+'.['+@IDKOKAMAGAZINA+'] = '+@tableNameTrupi+'.['+@IDKOKAMAGAZINA+'] 
				and  '+@tableNameKoka+'.STATUSIMPORTI = 0
		) '+@tableNameTrupi+' on '+@tableNameTrupi+'.['+@IDTRUPIKONVERTIMITUD+'] = T_TRUPIMAGAZINA.IDTRUPIMAGAZINA		
		INNER JOIN T_NIVELREGJISTRIMI ON T_KOKAMAGAZINA.IDNIVEL=T_NIVELREGJISTRIMI.IDNIVEL
		INNER JOIN T_KONFIGAMBJENTE ON T_KOKAMAGAZINA.IDKONFIGAMBJENTE=T_KONFIGAMBJENTE.IDKONFIGAMBJENTE
		LEFT OUTER JOIN T_KLIENTFURNITOR ON T_KOKAMAGAZINA.IDKLIENTFURNITOR=T_KLIENTFURNITOR.IDKLIENTFURNITOR
		LEFT OUTER JOIN T_DEGEADMINISTRATIVE ON T_KOKAMAGAZINA.IDDEGEADMINISTRATIVE=T_DEGEADMINISTRATIVE.IDDEGEADMINISTRATIVE
		LEFT OUTER JOIN T_ARTIKULLI ON T_TRUPIMAGAZINA.IDARTIKULL=T_ARTIKULLI.IDARTIKULLI
		LEFT OUTER JOIN T_NJESIARTIKULLI ON T_TRUPIMAGAZINA.IDNJESIA=T_NJESIARTIKULLI.IDNJESIA
		LEFT OUTER JOIN T_NJESIADMINISTRATIVE ON T_NJESIADMINISTRATIVE.IDNJESIADM=T_TRUPIMAGAZINA.IDMAG
		LEFT OUTER JOIN T_NDERMARJE ON T_KOKAMAGAZINA.IDNDERM=T_NDERMARJE.IDNDERMARJE 
		LEFT JOIN (
				SELECT kon.IDKOKAMAGAZINA, COUNT (*) as nr
				FROM  T_TRUPIMAGAZINA t 
				INNER JOIN dbo.T_KOKAMAGAZINA k ON t.IDKOKAMAGAZINA = k.IDKOKAMAGAZINA and T.IDSTATUSDOK<>2 
				INNER JOIN dbo.T_TRUPIMAGAZINA kon ON t. idtrupikonvertimUD=kon.IDTRUPIMAGAZINA
				GROUP BY kon.IDKOKAMAGAZINA
		) AS ngjyra on ngjyra.IDKOKAMAGAZINA=T_KOKAMAGAZINA.IDKOKAMAGAZINA

		LEFT JOIN (
				SELECT kon.IDKOKAMAGAZINA, COUNT (*) AS NR
				FROM  '+@tableNameTrupi+' t
				INNER JOIN dbo.'+@tableNameKoka+' k ON t.['+@IDKOKAMAGAZINA+'] = k.['+@IDKOKAMAGAZINA+'] and k.STATUSIMPORTI = 0 
				INNER JOIN dbo.T_TRUPIMAGAZINA kon ON t.['+@IDTRUPIKONVERTIMITUD+']=kon.IDTRUPIMAGAZINA
				GROUP BY kon.IDKOKAMAGAZINA 
		) AS ngjyra1 on ngjyra1.IDKOKAMAGAZINA=T_KOKAMAGAZINA.IDKOKAMAGAZINA '
 Set @sqlQuery4=' WHERE 
	T_KOKAMAGAZINA.IDNDERM='+@idndermarje+'  AND 
	T_KOKAMAGAZINA.IDSTATUSDOK=1 	and T_NIVELREGJISTRIMI.KODI = ''uh'' AND T_KONFIGAMBJENTE.IDKONFIGAMBJENTE NOT IN (
                                        SELECT  IDKONFIGAMBJENTE
                                        FROM    T_KUSHTEMPLATE
                                                INNER JOIN T_KUSHTE ON T_KUSHTEMPLATE.IDKUSHT = T_KUSHTE.IDKUSHT
                                                INNER JOIN T_ALTERNATIVAKUSHTI ON T_KUSHTEMPLATE.VLERA = T_ALTERNATIVAKUSHTI.IDALTERNATIVEKUSHTI
                                        WHERE   T_KUSHTE.KODI = ''V''
                                                AND ALTERNATIVA = ''PO'' )

select 	ID_DOKIMPORT, ID_DOKIMPORTKOKA, NENKATEGORIA, LLOJIDOKUMENTIT, KLIENTFURNITOR, EMERTIMIKF, NRDOK, NDERMARRJEKOD, DATEDOK, SHENIME, MAGAZINIERI, PERSHKRIMI, Adresa, KRIJUESI, IDRRESHTIMAGAZINA, KODIARTIKULLIT, NJESIA, SasiaFillestare, CMIMI, VLEFTA, MAGAZINA, Koeficenti, SASIA, NRKONVERTIMESH, PERSHKRIMARTIKULL, IDSTATUSDOK 
from
(
	 select 
	  a.IdKokaMagazina ID_DOKIMPORT, a.IdKokaMagazina ID_DOKIMPORTKOKA, a.Nenkategoria NENKATEGORIA, a.[Lloj Dokumenti] LLOJIDOKUMENTIT, a.[Klient/Furnitori] KLIENTFURNITOR,[emertimiKF] EMERTIMIKF, a.[Nr Dokumenti] NRDOK,
	  a.[Kod Ndermarrje] NDERMARRJEKOD, a.[Date Dokumenti] DATEDOK, a.Shenime SHENIME, a.Magazinieri MAGAZINIERI, a.Pershkrimi PERSHKRIMI, a.Adresa , a.Perdoruesi KRIJUESI, a.IdRreshtiMagazina IDRRESHTIMAGAZINA,
	  a.[Kodi i Artikullit] KODIARTIKULLIT, a.Njesia NJESIA, (isnull(a.Sasia,0)) SasiaFillestare, a.Cmimi CMIMI, a.Vlefta VLEFTA, a.Magazina MAGAZINA, a.Koeficenti, isnull(a.Sasia,0)-isnull(sum(a.sasiakonvertuar),0) as SASIA,      case when a.ngjyra = ''gri'' and a.ngjyra1= ''gri''  then 0 else  (select count(distinct IDKOKAMAGAZINAkonv) from @uhkonvertuar where IdKokaMagazina=a.IdKokaMagazina and IDKOKAMAGAZINAkonv is not null)  end as				  NRKONVERTIMESH, [PershkrimArtikull] as PERSHKRIMARTIKULL, a.ngjyra as NGJYRA, A.ngjyra1 AS NGJYRA1, IDSTATUSDOK from
	  @uhkonvertuar as a
	  group by IdKokaMagazina , IdKokaMagazina , a.Nenkategoria , a.[Lloj Dokumenti] , a.[Klient/Furnitori] , a.[Nr Dokumenti] , a.[Kod Ndermarrje] ,a.[Date Dokumenti], a.Shenime , a.Magazinieri , a.Pershkrimi , a.Adresa  ,		  a.IdRreshtiMagazina , a.[Kodi i Artikullit], a.NJESIA, a.Sasia, a.CMIMI, a.VLEFTA, a.MAGAZINA, a.Koeficenti, EMERTIMIKF, PERSHKRIMARTIKULL, Perdoruesi, a.ngjyra, a.ngjyra1, a.IDSTATUSDOK
 ) as a 
where sasia>0 '
	

print (@sqlQuery)
print (@sqlQuery1)
print (@sqlQuery2)
print (@sqlQuery3)
print (@sqlQuery4)
Exec (@sqlQuery+@sqlQuery1+@sqlQuery2+@sqlQuery3+@sqlQuery4)
	

END
GO
IF OBJECT_ID(N'dbo.prc_Integrim_lexoExportinSipasFormatit') IS NOT NULL DROP PROCEDURE [dbo].[prc_Integrim_lexoExportinSipasFormatit];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[prc_Integrim_lexoExportinSipasFormatit] (
	@EMERKONFIGURIMI T_PERSHKRIM,
	@NDERMARRJEKOD T_KOD_VAR
)
AS
BEGIN

SELECT FORMATDESTINACION, URLDESTINACION, NDERMARRJEDESTINACION, EMERTABELEKOKA, EMERTABELETRUPI, EMERKONFIGEXPORTI, EMERFORMAT, 
SUBSTRING(KOLONATKOKA, 1, (LEN(KOLONATKOKA) - 1)) AS KOLONATKOKA, CASE WHEN KOLONATTRUPI = '' THEN '' ELSE SUBSTRING(KOLONATTRUPI, 1, (LEN(KOLONATTRUPI) - 1)) END AS KOLONATTRUPI, SUBSTRING(KOLONATKOKAPERDORUESI, 1, (LEN(KOLONATKOKAPERDORUESI) - 1)) AS KOLONATKOKAPERDORUESI, 
CASE WHEN KOLONATTRUPIPERDORUESI = '' THEN '' ELSE SUBSTRING(KOLONATTRUPIPERDORUESI, 1, (LEN(KOLONATTRUPIPERDORUESI) - 1)) END AS KOLONATTRUPIPERDORUESI
FROM (
	SELECT  FORMATDESTINACION, URLDESTINACION, NDERMARRJEDESTINACION, EMERTABELEKOKA, EMERTABELETRUPI, EMER AS EMERKONFIGEXPORTI, T_KOKAFORMATIMPORTI.KODI AS EMERFORMAT,
	ISNULL((SELECT '[' + ISNULL(T_KONTROLLEGRIDA.EMERIMPORTI, T_KONTROLLE.EMERIMPORTI) + ']' + ', ' FROM T_TRUPIFORMATIMPORTI 
		LEFT OUTER JOIN T_KONTROLLEGRIDA ON T_TRUPIFORMATIMPORTI.IDKONTROLL = T_KONTROLLEGRIDA.ID AND T_TRUPIFORMATIMPORTI.TIPI = 2 AND SHFAQIMPORTI = 1
		LEFT OUTER JOIN T_KONTROLLE ON T_TRUPIFORMATIMPORTI.IDKONTROLL = T_KONTROLLE.IDKONTROLL AND T_TRUPIFORMATIMPORTI.TIPI = 1 AND T_KONTROLLE.SHFAQIMPORTI = 1
		WHERE  T_TRUPIFORMATIMPORTI.IDKOKA = T_KOKAFORMATIMPORTI.IDKOKA  AND ((T_TRUPIFORMATIMPORTI.VISIBLE = 1 AND T_TRUPIFORMATIMPORTI.FUSHEKOKEAPOTRUPI = 1) OR T_TRUPIFORMATIMPORTI.FUSHEKOKEAPOTRUPI = 3) FOR XML PATH('')),'') AS KOLONATKOKA,
	ISNULL((SELECT '[' + ISNULL(T_KONTROLLEGRIDA.EMERIMPORTI, T_KONTROLLE.EMERIMPORTI) + ']' + ', ' FROM T_TRUPIFORMATIMPORTI 
		LEFT OUTER JOIN T_KONTROLLEGRIDA ON T_TRUPIFORMATIMPORTI.IDKONTROLL = T_KONTROLLEGRIDA.ID AND T_TRUPIFORMATIMPORTI.TIPI = 2 AND SHFAQIMPORTI = 1
		LEFT OUTER JOIN T_KONTROLLE ON T_TRUPIFORMATIMPORTI.IDKONTROLL = T_KONTROLLE.IDKONTROLL AND T_TRUPIFORMATIMPORTI.TIPI = 1 AND T_KONTROLLE.SHFAQIMPORTI = 1
		WHERE  T_TRUPIFORMATIMPORTI.IDKOKA = T_KOKAFORMATIMPORTI.IDKOKA  AND ((T_TRUPIFORMATIMPORTI.VISIBLE = 1 AND T_TRUPIFORMATIMPORTI.FUSHEKOKEAPOTRUPI = 2) OR T_TRUPIFORMATIMPORTI.FUSHEKOKEAPOTRUPI = 3) FOR XML PATH('')),'') AS KOLONATTRUPI,
	ISNULL((SELECT '[' + T_TRUPIFORMATIMPORTI.EMERIMPORTI + ']' + ', ' FROM T_TRUPIFORMATIMPORTI 
		WHERE  T_TRUPIFORMATIMPORTI.IDKOKA = T_KOKAFORMATIMPORTI.IDKOKA  AND ((T_TRUPIFORMATIMPORTI.VISIBLE = 1 AND T_TRUPIFORMATIMPORTI.FUSHEKOKEAPOTRUPI = 1) OR T_TRUPIFORMATIMPORTI.FUSHEKOKEAPOTRUPI = 3) FOR XML PATH('')),'') AS KOLONATKOKAPERDORUESI,
	ISNULL((SELECT '[' + T_TRUPIFORMATIMPORTI.EMERIMPORTI + ']' + ', ' FROM T_TRUPIFORMATIMPORTI 
		WHERE  T_TRUPIFORMATIMPORTI.IDKOKA = T_KOKAFORMATIMPORTI.IDKOKA  AND ((T_TRUPIFORMATIMPORTI.VISIBLE = 1 AND T_TRUPIFORMATIMPORTI.FUSHEKOKEAPOTRUPI = 2) OR T_TRUPIFORMATIMPORTI.FUSHEKOKEAPOTRUPI = 3) FOR XML PATH('')),'') AS KOLONATTRUPIPERDORUESI
	  FROM T_KONFIGEXPORTI 
	  INNER JOIN T_KOKAFORMATIMPORTI ON T_KONFIGEXPORTI.FORMATI = T_KOKAFORMATIMPORTI.IDKOKA
	  INNER JOIN T_NDERMARJE ON T_KONFIGEXPORTI.IDNDERMARJE = T_NDERMARJE.IDNDERMARJE
	  WHERE T_KONFIGEXPORTI.IDSTATUSDOK = 1 AND T_NDERMARJE.IDSTATUSDOK = 1 AND T_KOKAFORMATIMPORTI.IDSTATUSDOK = 1 AND NDERMARJEKODI = @NDERMARRJEKOD AND EMER = @EMERKONFIGURIMI AND T_KONFIGEXPORTI.LLOJI = 2 --SQL
) AS GRUPIM

END
GO
IF OBJECT_ID(N'dbo.prc_Integrim_lexoFurnitorePasDatesSeFundit') IS NOT NULL DROP PROCEDURE [dbo].[prc_Integrim_lexoFurnitorePasDatesSeFundit];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROCEDURE [dbo].[prc_Integrim_lexoFurnitorePasDatesSeFundit] (
	@NRSEL AS VARCHAR(MAX),
	@NRCHUNK AS VARCHAR(MAX),
	@DTFUNDITLEXUAR VARCHAR(MAX),
	@NDERMARRJEKOD T_KOD_VAR,
	@PERDORUES T_KOD_VAR
)
AS
BEGIN
  --GJENERUAR NGA IMB SERVER API v2.1.0 GJATE UPGRADE
DECLARE @SHPREHJE AS VARCHAR(8000)
DECLARE @SHPREHJE2 AS VARCHAR(8000)
	DECLARE @SHPREHJE3 AS VARCHAR(8000)
	DECLARE @SHPREHJE4 AS VARCHAR(8000)

SET @SHPREHJE = 'SELECT IDKLIENTFURNITOR ID, KODKLIENTFURNITOR, EMERKERKRIMIKF, EMERTIMIKF, NIPTKF, MONEDHAKOD, PERSHKRIMNIVELCMIMI, ZBRITJEANALITIKE, TELKF, EMAILKF,SHTETIKF,AUTONGARKESE, TIPIID, FAXKF, ADRESA, QYTETIKODI, KODKATEGORIZBRITJE,
AKTIVKF, PERSHKRIMGRUPI1, PERSHKRIMGRUPI2, PERSHKRIMGRUPI3, KODNIVELZBRITJE, DTMODIFIKIM, IDSTATUSDOK 
FROM (SELECT IDKLIENTFURNITOR, KODKLIENTFURNITOR, EMERKERKRIMIKF, EMERTIMIKF, NIPTKF, MONEDHAKOD, PERSHKRIMNIVELCMIMI, ZBRITJEANALITIKE, TELKF, EMAILKF,SHTETIKF,AUTONGARKESE, TIPIID, FAXKF, ADRESA, QYTETIKODI, KODKATEGORIZBRITJE,
AKTIVKF, PERSHKRIMGRUPI1, PERSHKRIMGRUPI2, PERSHKRIMGRUPI3, KODNIVELZBRITJE, DTMODIFIKIM, IDSTATUSDOK, ROW_NUMBER() OVER (ORDER BY DTMODIFIKIM, IDKLIENTFURNITOR) AS NR_RRESHTI
 FROM (
 SELECT T_KLIENTFURNITOR.IDKLIENTFURNITOR, KODKLIENTFURNITOR, EMERKERKRIMIKF, EMERTIMIKF, NIPTKF, T_MONEDHA.MONEDHAKOD, T_NIVELCMIMI.KODNIVELCMIMI AS PERSHKRIMNIVELCMIMI, ZBRITJEANALITIKE, TELKF, EMAILKF,SHTETIKF,AUTONGARKESE, TIPIID, FAXKF, ADRESA, QYTETIKODI, KODKATEGORIZBRITJE, T_KLIENTFURNITOR.AKTIVKF, LEFT(GRUPEKF1.PERSHKRIMGRUPI,50) AS PERSHKRIMGRUPI1, LEFT(GRUPEKF2.PERSHKRIMGRUPI,50) AS PERSHKRIMGRUPI2, LEFT(GRUPEKF3.PERSHKRIMGRUPI,50) AS PERSHKRIMGRUPI3, T_NIVELZBRITJE.KODNIVELZBRITJE,
CASE WHEN T_KLIENTFURNITOR.DTMODIFIKIMI IS NULL THEN T_KLIENTFURNITOR.DTKRIJIMI ELSE T_KLIENTFURNITOR.DTMODIFIKIMI END AS DTMODIFIKIM, T_KLIENTFURNITOR.IDSTATUSDOK
FROM T_KLIENTFURNITOR
  INNER JOIN T_NDERMARJE ON T_NDERMARJE.IDNDERMARJE =  T_KLIENTFURNITOR.IDNDERMARJE
  LEFT OUTER JOIN T_LLOGARI ON T_LLOGARI.IDLLOGARI = T_KLIENTFURNITOR.IDLLOGARI
  LEFT OUTER JOIN T_MONEDHA ON T_MONEDHA.IDMONEDHA = T_LLOGARI.MONEDHA
  LEFT OUTER JOIN T_NIVELCMIMI ON T_NIVELCMIMI.IDNIVELCMIMI = T_KLIENTFURNITOR.IDNIVELCMIMI
  LEFT OUTER JOIN T_ADRESAKLIENTFURNITOR ON T_ADRESAKLIENTFURNITOR.IDKLIENTFURNITOR = T_KLIENTFURNITOR.IDKLIENTFURNITOR
  LEFT OUTER JOIN T_QYTETI ON T_QYTETI.IDQYTETI = T_KLIENTFURNITOR.QYTETIKF '
SET @SHPREHJE2 = '  
  LEFT OUTER JOIN T_KOKAKATEGORIZBRITJE ON T_KOKAKATEGORIZBRITJE.IDKOKAKATEGORIZBRITJE = T_KLIENTFURNITOR.IDKATZBRITJE
  LEFT OUTER JOIN T_GRUPEKF AS GRUPEKF1 ON GRUPEKF1.IDGRUPI = T_KLIENTFURNITOR.GRUPIM1KF
  LEFT OUTER JOIN T_GRUPEKF AS GRUPEKF2 ON GRUPEKF2.IDGRUPI = T_KLIENTFURNITOR.GRUPIM2KF
  LEFT OUTER JOIN T_GRUPEKF AS GRUPEKF3 ON GRUPEKF3.IDGRUPI = T_KLIENTFURNITOR.GRUPIM3KF
  LEFT OUTER JOIN T_NIVELZBRITJE ON T_KLIENTFURNITOR.ZBRITJEANALITIKE = T_NIVELZBRITJE.IDNIVELZBRITJE
  WHERE ISNULL(CASE WHEN T_KLIENTFURNITOR.DTMODIFIKIMI IS NULL THEN T_KLIENTFURNITOR.DTKRIJIMI ELSE T_KLIENTFURNITOR.DTMODIFIKIMI END, ''01/01/1920'') > ''' +  @DTFUNDITLEXUAR  + ''' 
  AND NDERMARJEKODI = ''' + @NDERMARRJEKOD + ''' AND T_NDERMARJE.IDSTATUSDOK = 1 AND T_KLIENTFURNITOR.LLOJIKF = 0) AS TRUPI ) AS CHUNK '
SET @SHPREHJE3 = ' WHERE  NR_RRESHTI BETWEEN (' + @NRSEL + ' * ' + @NRCHUNK + ' - ' + @NRSEL + ' + 1) AND (' + @NRSEL + ' * ' + @NRCHUNK + ') '	
SET @SHPREHJE4 = ' ORDER BY DTMODIFIKIM ' 

IF (@NRSEL > 0 AND  @NRCHUNK > 0)
BEGIN
  EXEC (@SHPREHJE + @SHPREHJE2 + @SHPREHJE3 + @SHPREHJE4)
  PRINT (@SHPREHJE + @SHPREHJE2 + @SHPREHJE3 + @SHPREHJE4)
END
ELSE
BEGIN 
  EXEC (@SHPREHJE + @SHPREHJE2 + @SHPREHJE4)
  PRINT (@SHPREHJE + @SHPREHJE2 +  @SHPREHJE4)
END 
END
GO
IF OBJECT_ID(N'dbo.prc_Integrim_lexoFushaDheVleraDefaultPerImportKoka') IS NOT NULL DROP PROCEDURE [dbo].[prc_Integrim_lexoFushaDheVleraDefaultPerImportKoka];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[prc_Integrim_lexoFushaDheVleraDefaultPerImportKoka] (
	@IDKOKA T_FOR_KEY
)
AS
BEGIN

SELECT ISNULL(T_KONTROLLEGRIDA.EMERIMPORTI, T_KONTROLLE.EMERIMPORTI) AS EMERTIMIDB, T_TRUPIFORMATIMPORTI.EMERIMPORTI AS EMERTIMIPERDORUESI, VLERADEFAULT 
FROM T_TRUPIFORMATIMPORTI 
LEFT OUTER JOIN T_KONTROLLEGRIDA ON T_TRUPIFORMATIMPORTI.IDKONTROLL = T_KONTROLLEGRIDA.ID AND T_TRUPIFORMATIMPORTI.TIPI = 2 AND SHFAQIMPORTI = 1
LEFT OUTER JOIN T_KONTROLLE ON T_TRUPIFORMATIMPORTI.IDKONTROLL = T_KONTROLLE.IDKONTROLL AND T_TRUPIFORMATIMPORTI.TIPI = 1 AND T_KONTROLLE.SHFAQIMPORTI = 1
WHERE IDKOKA = @IDKOKA AND ISNULL(T_KONTROLLEGRIDA.EMERIMPORTI, T_KONTROLLE.EMERIMPORTI) IS NOT NULL AND ((FUSHEKOKEAPOTRUPI = 1 AND T_TRUPIFORMATIMPORTI.VISIBLE = 1) OR FUSHEKOKEAPOTRUPI = 3)
ORDER BY RENDI ASC

END
GO
IF OBJECT_ID(N'dbo.prc_Integrim_lexoFushaDheVleraDefaultPerImportReceptura') IS NOT NULL DROP PROCEDURE [dbo].[prc_Integrim_lexoFushaDheVleraDefaultPerImportReceptura];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
Create PROCEDURE [dbo].[prc_Integrim_lexoFushaDheVleraDefaultPerImportReceptura] (
	@IDKOKA T_FOR_KEY
)
AS
BEGIN

SELECT ISNULL(T_KONTROLLEGRIDA.EMERIMPORTI, T_KONTROLLE.EMERIMPORTI) AS EMERTIMIDB, T_TRUPIFORMATIMPORTI.EMERIMPORTI AS EMERTIMIPERDORUESI, VLERADEFAULT 
FROM T_TRUPIFORMATIMPORTI 
LEFT OUTER JOIN T_KONTROLLEGRIDA ON T_TRUPIFORMATIMPORTI.IDKONTROLL = T_KONTROLLEGRIDA.ID AND T_TRUPIFORMATIMPORTI.TIPI = 2 AND SHFAQIMPORTI = 1
LEFT OUTER JOIN T_KONTROLLE ON T_TRUPIFORMATIMPORTI.IDKONTROLL = T_KONTROLLE.IDKONTROLL AND T_TRUPIFORMATIMPORTI.TIPI = 1 AND T_KONTROLLE.SHFAQIMPORTI = 1
WHERE IDKOKA = @IDKOKA AND ISNULL(T_KONTROLLEGRIDA.EMERIMPORTI, T_KONTROLLE.EMERIMPORTI) IS NOT NULL AND ((FUSHEKOKEAPOTRUPI = 4 AND T_TRUPIFORMATIMPORTI.VISIBLE = 1) OR FUSHEKOKEAPOTRUPI = 5)
ORDER BY RENDI ASC

END
GO
IF OBJECT_ID(N'dbo.prc_Integrim_lexoFushaDheVleraDefaultPerImportTrupi') IS NOT NULL DROP PROCEDURE [dbo].[prc_Integrim_lexoFushaDheVleraDefaultPerImportTrupi];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[prc_Integrim_lexoFushaDheVleraDefaultPerImportTrupi] (
	@IDKOKA T_FOR_KEY
)
AS
BEGIN

SELECT ISNULL(T_KONTROLLEGRIDA.EMERIMPORTI, T_KONTROLLE.EMERIMPORTI) AS EMERTIMIDB, T_TRUPIFORMATIMPORTI.EMERIMPORTI AS EMERTIMIPERDORUESI, VLERADEFAULT 
FROM T_TRUPIFORMATIMPORTI 
LEFT OUTER JOIN T_KONTROLLEGRIDA ON T_TRUPIFORMATIMPORTI.IDKONTROLL = T_KONTROLLEGRIDA.ID AND T_TRUPIFORMATIMPORTI.TIPI = 2 AND SHFAQIMPORTI = 1
LEFT OUTER JOIN T_KONTROLLE ON T_TRUPIFORMATIMPORTI.IDKONTROLL = T_KONTROLLE.IDKONTROLL AND T_TRUPIFORMATIMPORTI.TIPI = 1 AND T_KONTROLLE.SHFAQIMPORTI = 1
WHERE IDKOKA = @IDKOKA AND ISNULL(T_KONTROLLEGRIDA.EMERIMPORTI, T_KONTROLLE.EMERIMPORTI) IS NOT NULL AND (((FUSHEKOKEAPOTRUPI = 2 AND T_TRUPIFORMATIMPORTI.VISIBLE = 1) OR FUSHEKOKEAPOTRUPI = 3) OR ( FUSHEKOKEAPOTRUPI = 5))
ORDER BY RENDI ASC

END
GO
IF OBJECT_ID(N'dbo.prc_Integrim_lexoGrupPasDatesSeFundit') IS NOT NULL DROP PROCEDURE [dbo].[prc_Integrim_lexoGrupPasDatesSeFundit];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROCEDURE [dbo].[prc_Integrim_lexoGrupPasDatesSeFundit] (
	@NRSEL AS VARCHAR(MAX),
	@NRCHUNK AS VARCHAR(MAX),
	@DTFUNDITLEXUAR VARCHAR(MAX),
	@NDERMARRJEKOD T_KOD_VAR,
	@PERDORUES T_KOD_VAR
)
AS
BEGIN
DECLARE @SHPREHJE AS VARCHAR(8000)
DECLARE @SHPREHJE2 AS VARCHAR(8000)
DECLARE @SHPREHJE3 AS VARCHAR(8000)
DECLARE @SHPREHJE4 AS VARCHAR(8000)

SET @SHPREHJE = '
SELECT	IDKODIFIKIMI ID, KODKODIFIKIMI, PERSHKRIMKODIFIKIMI, DTMODIFIKIM, IDSTATUSDOK 
FROM	(	SELECT	IDKODIFIKIMI, KODKODIFIKIMI, PERSHKRIMKODIFIKIMI, DTMODIFIKIM, IDSTATUSDOK, ROW_NUMBER() OVER (ORDER BY DTMODIFIKIM, IDKODIFIKIMI) AS NR_RRESHTI 
			FROM	(	SELECT	IDKODIFIKIMI, KODKODIFIKIMI, PERSHKRIMKODIFIKIMI, DTMODIFIKIM, IDSTATUSDOK 
						FROM	(	SELECT	IDKODIFIKIMI, KODKODIFIKIMI, PERSHKRIMKODIFIKIMI, 
											CASE WHEN T_KODIFIKIMARTIKULLI.DTMODIFIKIMI IS NULL 
													THEN T_KODIFIKIMARTIKULLI.DTKRIJIMI 
												 ELSE T_KODIFIKIMARTIKULLI.DTMODIFIKIMI END AS DTMODIFIKIM, 
											T_KODIFIKIMARTIKULLI.IDSTATUSDOK 
									FROM	T_KODIFIKIMARTIKULLI
											INNER JOIN T_NDERMARJE ON T_NDERMARJE.IDNDERMARJE =  T_KODIFIKIMARTIKULLI.IDNDERMARJE 
'
SET @SHPREHJE2 = '					WHERE	NIVELKODIFIKIMI = 1 
											AND ISNULL(CASE WHEN T_KODIFIKIMARTIKULLI.DTMODIFIKIMI IS NULL 
																THEN T_KODIFIKIMARTIKULLI.DTKRIJIMI 
															ELSE T_KODIFIKIMARTIKULLI.DTMODIFIKIMI END, ''01/01/1920'') > ''' +  @DTFUNDITLEXUAR + ''' 
											AND NDERMARJEKODI = ''' + @NDERMARRJEKOD + '''
								 ) AS TRUPI
					 ) AS CHUNK 
		 ) AS FINAL 
'
SET @SHPREHJE3 = ' 
WHERE  NR_RRESHTI BETWEEN (' + @NRSEL + ' * ' + @NRCHUNK + ' - ' + @NRSEL + ' + 1) AND (' + @NRSEL + ' * ' + @NRCHUNK + ') 
'	
SET @SHPREHJE4 = ' 
ORDER BY DTMODIFIKIM 
' 

IF (@NRSEL > 0 AND  @NRCHUNK > 0)
BEGIN
  EXEC (@SHPREHJE + @SHPREHJE2 + @SHPREHJE3 + @SHPREHJE4)
  PRINT (@SHPREHJE + @SHPREHJE2 + @SHPREHJE3 + @SHPREHJE4)
END
ELSE
BEGIN 
  EXEC (@SHPREHJE + @SHPREHJE2 + @SHPREHJE4)
  PRINT (@SHPREHJE + @SHPREHJE2 +  @SHPREHJE4)
END 
END
GO
IF OBJECT_ID(N'dbo.prc_Integrim_lexoGrupeKFPasDatesSeFundit') IS NOT NULL DROP PROCEDURE [dbo].[prc_Integrim_lexoGrupeKFPasDatesSeFundit];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROCEDURE [dbo].[prc_Integrim_lexoGrupeKFPasDatesSeFundit] (
	@NRSEL AS VARCHAR(MAX),
	@NRCHUNK AS VARCHAR(MAX),
	@DTFUNDITLEXUAR VARCHAR(MAX),
	@NDERMARRJEKOD T_KOD_VAR,
	@PERDORUES T_KOD_VAR
)
AS
BEGIN

DECLARE @SHPREHJE AS VARCHAR(8000)
DECLARE @SHPREHJE2 AS VARCHAR(8000)
	DECLARE @SHPREHJE3 AS VARCHAR(8000)
	DECLARE @SHPREHJE4 AS VARCHAR(8000)
DECLARE @AUTORIZIM AS VARCHAR(8000)

SET @AUTORIZIM = ''
--IF(@PERDORUES <> '')	
--	SET @AUTORIZIM = ' (T_ARTIKULLI.IDARTIKULLI in (select IDLIDHESE  from  T_LIDHJEAUTORIZIM  where T_LIDHJEAUTORIZIM.IDSTATUSDOK=1 
--		and IDAUTORIZIMEKOKA in (select IDAUTORIZIMKOKA  from T_AUTORIZIMTRUPI  where IDPERDORUESI=(SELECT IDPERDORUES FROM T_PERDORUESI WHERE PERDORUESUSERNAME=''' + @PERDORUES + ''')) 
--		and IDLLOJI in (select idllojbuxheti from T_LLOJBUXHETI  where KODLLOJBUXHETI=''Artikulli''))
--	 or T_ARTIKULLI.IDARTIKULLI not in (select idlidhese from T_LIDHJEAUTORIZIM where IDLLOJI in (select idllojbuxheti from T_LLOJBUXHETI  where KODLLOJBUXHETI=''Artikulli'') 
--		and T_LIDHJEAUTORIZIM.IDSTATUSDOK=1)) AND '
--ELSE SET @AUTORIZIM = ''

SET @SHPREHJE = '
SELECT	IDGRUPI	ID, KODGRUPI, PERSHKRIMGRUPI, IDSTATUSDOK, LLOJKF, DTMODIFIKIM 
FROM	(	SELECT	IDGRUPI, KODGRUPI, PERSHKRIMGRUPI, IDSTATUSDOK, LLOJKF, DTMODIFIKIM, ROW_NUMBER() OVER (ORDER BY DTMODIFIKIM, IDGRUPI) AS NR_RRESHTI 
			FROM	(	SELECT	T_GRUPEKF.IDGRUPI, [KODGRUPI], [PERSHKRIMGRUPI], T_GRUPEKF.[IDSTATUSDOK], [LLOJKF],
								CASE WHEN T_GRUPEKF.DTMODIFIKIMI IS NULL THEN T_GRUPEKF.DTKRIJIMI ELSE T_GRUPEKF.DTMODIFIKIMI END AS DTMODIFIKIM
						FROM	T_GRUPEKF 
								INNER JOIN T_NDERMARJE ON T_GRUPEKF.IDNDERMARJE=T_NDERMARJE.IDNDERMARJE 
'
SET @SHPREHJE2 = '		WHERE	LLOJKODIFIKIMI = 1 ' + @AUTORIZIM + '
								AND ISNULL(CASE WHEN T_GRUPEKF.DTMODIFIKIMI IS NULL THEN T_GRUPEKF.DTKRIJIMI ELSE T_GRUPEKF.DTMODIFIKIMI END, ''01/01/1920'') > ''' +  @DTFUNDITLEXUAR + ''' 
								AND NDERMARJEKODI = ''' + @NDERMARRJEKOD + ''' AND  T_NDERMARJE.IDSTATUSDOK = 1
					 ) AS TRUPI
		 ) AS CHUNK 
'
SET @SHPREHJE3 = ' 
WHERE  NR_RRESHTI BETWEEN (' + @NRSEL + ' * ' + @NRCHUNK + ' - ' + @NRSEL + ' + 1) AND (' + @NRSEL + ' * ' + @NRCHUNK + ') 
'	
SET @SHPREHJE4 = ' 
ORDER BY DTMODIFIKIM 
' 

IF (@NRSEL > 0 AND  @NRCHUNK > 0)
BEGIN
  EXEC (@SHPREHJE + @SHPREHJE2 + @SHPREHJE3 + @SHPREHJE4)
  PRINT (@SHPREHJE + @SHPREHJE2 + @SHPREHJE3 + @SHPREHJE4)
END
ELSE
BEGIN 
  EXEC (@SHPREHJE + @SHPREHJE2 + @SHPREHJE4)
  PRINT (@SHPREHJE + @SHPREHJE2 +  @SHPREHJE4)
END 
END
GO
IF OBJECT_ID(N'dbo.prc_Integrim_lexoInfoCmimiArtikulliShitje') IS NOT NULL DROP PROCEDURE [dbo].[prc_Integrim_lexoInfoCmimiArtikulliShitje];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROCEDURE [dbo].[prc_Integrim_lexoInfoCmimiArtikulliShitje] (
	@NRSEL				AS VARCHAR(MAX),
	@NRCHUNK			AS VARCHAR(MAX),
	@DTFUNDITLEXUAR		VARCHAR(MAX),
	@NDERMARRJEKOD		T_KOD_VAR,
	@KODARTIKULLI		T_KOD_VAR,
	@KODKLIENTFURNITOR	T_KOD_VAR
)
AS
BEGIN
declare @shprehje1  varchar(max);
declare @shprehje2  varchar(max);
declare @shprehje3  varchar(max);

set @shprehje1 = '
select KODI,IDNJESIA ,CMIMI ,KODKLIENTFURNITOR,DTMODIFIKIM  from (
select  a.KODARTIKULLI as KODI ,idnjesia ,cmimi  =(  case 
when t.idnjesia = a.NJESI1ARTIKULLI then cmimi
when t.idnjesia  = a.NJESI2ARTIKULLI then cmimi / KOEFICENTARTIKULLI
end)   ,kl.KODKLIENTFURNITOR as KODKLIENTFURNITOR ,coalesce(k.DTMODIFIKIMI, k.DTKRIJIMI) AS DTMODIFIKIM,ROW_NUMBER() OVER(PARTITION BY k.IDKLIENTFURNITOR ,KODI ORDER BY coalesce(k.DTMODIFIKIMI, k.DTKRIJIMI) DESC ) rk1
from T_TRUPISHITJE t join T_KOKASHITJE k on t.IDSHITJEKOKA = k.IDSHITJEKOKA 
join T_NDERMARJE n on k.IDNDERM = n.IDNDERMARJE and n.IDSTATUSDOK = 1
join T_ARTIKULLI a on a.IDARTIKULLI = t.IDKODI and a.IDSTATUSDOK  = 1 
 join T_KONFIGAMBJENTE tk on tk.IDKONFIGAMBJENTE = k.IDKONFIGAMBJENTE
 join T_KLIENTFURNITOR kl on kl.IDKLIENTFURNITOR = k.IDKLIENTFURNITOR and kl.IDSTATUSDOK = 1
where k.IDSTATUSDOK = 1  and tk.IDKATDOK = 1 and   ISNULL(CASE WHEN k.DTMODIFIKIMI IS NULL THEN k.DTKRIJIMI ELSE k.DTMODIFIKIMI END, ''01/01/1920'') > ''' +  @DTFUNDITLEXUAR  + '''  and
 ' 
 if( @KODARTIKULLI <>''  )
 SET @SHPREHJE1 += '  idkodi = (select idartikulli from t_artikulli  a join T_NDERMARJE n on a.IDNDERMARJE = n.IDNDERMARJE   where kodartikulli = '''+@KODARTIKULLI+'''  and NDERMARJEKODI = '''+@NDERMARRJEKOD+''') and '
 else
 SET @SHPREHJE1 +=''

 if( @KODKLIENTFURNITOR<>'')

 SET @SHPREHJE1 += 'k.IDKLIENTFURNITOR = (select IDKLIENTFURNITOR from T_KLIENTFURNITOR kl join T_NDERMARJE n on kl.IDNDERMARJE = n.IDNDERMARJE where KODKLIENTFURNITOR = '''+@KODKLIENTFURNITOR +''' and NDERMARJEKODI = '''+@NDERMARRJEKOD+''' ) and   '
  else
 SET @SHPREHJE1 +=''

 set @shprehje2 = '  NDERMARJEKODI = '''+@NDERMARRJEKOD+''' )trupiri
where trupiri.rk1 = 1  
 
'
exec(@shprehje1+@shprehje2)
print(@shprehje1+@shprehje2)
end
GO
IF OBJECT_ID(N'dbo.prc_Integrim_lexoKategoriPasDatesSeFundit') IS NOT NULL DROP PROCEDURE [dbo].[prc_Integrim_lexoKategoriPasDatesSeFundit];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROCEDURE [dbo].[prc_Integrim_lexoKategoriPasDatesSeFundit] (
	@NRSEL AS VARCHAR(MAX),
	@NRCHUNK AS VARCHAR(MAX),
	@DTFUNDITLEXUAR VARCHAR(MAX),
	@NDERMARRJEKOD T_KOD_VAR,
	@PERDORUES T_KOD_VAR
)
AS
BEGIN
DECLARE @SHPREHJE AS VARCHAR(8000)
DECLARE @SHPREHJE2 AS VARCHAR(8000)
	DECLARE @SHPREHJE3 AS VARCHAR(8000)
	DECLARE @SHPREHJE4 AS VARCHAR(8000)

SET @SHPREHJE = '
SELECT	IDGRUPI as ID, PERSHKRIMGRUPI, LLOJKODIFIKIMI, DTMODIFIKIM, IDSTATUSDOK 
FROM	(	SELECT	IDGRUPI, PERSHKRIMGRUPI, LLOJKODIFIKIMI, DTMODIFIKIM, IDSTATUSDOK, ROW_NUMBER() OVER (ORDER BY DTMODIFIKIM, IDGRUPI) AS NR_RRESHTI
			FROM	(	SELECT	T_GRUPEKF.IDGRUPI, LEFT(PERSHKRIMGRUPI,50) AS PERSHKRIMGRUPI, LLOJKODIFIKIMI,
								CASE WHEN T_GRUPEKF.DTMODIFIKIMI IS NULL THEN T_GRUPEKF.DTKRIJIMI ELSE T_GRUPEKF.DTMODIFIKIMI END AS DTMODIFIKIM, T_GRUPEKF.IDSTATUSDOK
						FROM	T_GRUPEKF
								INNER JOIN T_NDERMARJE ON T_NDERMARJE.IDNDERMARJE =  T_GRUPEKF.IDNDERMARJE 
'
 SET @SHPREHJE2 = '		WHERE	T_NDERMARJE.IDSTATUSDOK = 1 AND T_GRUPEKF.IDPRINDI IS NULL 
								AND ISNULL(CASE WHEN T_GRUPEKF.DTMODIFIKIMI IS NULL THEN T_GRUPEKF.DTKRIJIMI ELSE T_GRUPEKF.DTMODIFIKIMI END,''01/01/1920'') > ''' +  @DTFUNDITLEXUAR + ''' 
								AND NDERMARJEKODI = ''' + @NDERMARRJEKOD + ''' AND T_NDERMARJE.IDSTATUSDOK = 1 AND T_GRUPEKF.LLOJKF = 0
					 ) AS TRUPI
		 ) AS CHUNK 
'
SET @SHPREHJE3 = ' 
WHERE  NR_RRESHTI BETWEEN (' + @NRSEL + ' * ' + @NRCHUNK + ' - ' + @NRSEL + ' + 1) AND (' + @NRSEL + ' * ' + @NRCHUNK + ') 
'	
SET @SHPREHJE4 = ' 
ORDER BY DTMODIFIKIM 
' 

IF (@NRSEL > 0 AND  @NRCHUNK > 0)
BEGIN
  EXEC (@SHPREHJE + @SHPREHJE2 + @SHPREHJE3 + @SHPREHJE4)
  PRINT (@SHPREHJE + @SHPREHJE2 + @SHPREHJE3 + @SHPREHJE4)
END
ELSE
BEGIN 
  EXEC (@SHPREHJE + @SHPREHJE2 + @SHPREHJE4)
  PRINT (@SHPREHJE + @SHPREHJE2 +  @SHPREHJE4)
END 
END
GO
IF OBJECT_ID(N'dbo.prc_Integrim_lexoKategoriZbritjePasDatesSeFundit') IS NOT NULL DROP PROCEDURE [dbo].[prc_Integrim_lexoKategoriZbritjePasDatesSeFundit];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE  PROCEDURE [dbo].[prc_Integrim_lexoKategoriZbritjePasDatesSeFundit] (
	@NRSEL AS VARCHAR(MAX),
	@NRCHUNK AS VARCHAR(MAX),
	@DTFUNDITLEXUAR VARCHAR(MAX),
	@NDERMARRJEKOD T_KOD_VAR,
	@PERDORUES T_KOD_VAR
)
AS
BEGIN
DECLARE @SHPREHJE AS VARCHAR(8000)
DECLARE @SHPREHJE2 AS VARCHAR(8000)
	DECLARE @SHPREHJE3 AS VARCHAR(8000)
	DECLARE @SHPREHJE4 AS VARCHAR(8000)

SET @SHPREHJE = '
select ID, KODKATEGORIZBRITJE, PERSHKRIMKATEGORIZBRITJE, ZBRITJA, LLOJI, DTMODIFIKIM, IDSTATUSDOK from(
SELECT IDKOKAKATEGORIZBRITJE as ID, KODKATEGORIZBRITJE, PERSHKRIMKATEGORIZBRITJE, ZBRITJA, LLOJI, DTMODIFIKIM, IDSTATUSDOK , NR_RRESHTI1,ROW_NUMBER() OVER (ORDER BY DTMODIFIKIM, IDKOKAKATEGORIZBRITJE) AS NR_RRESHTI
FROM(	SELECT	IDKOKAKATEGORIZBRITJE, KODKATEGORIZBRITJE, PERSHKRIMKATEGORIZBRITJE, ZBRITJA, LLOJI,IDTRUPIKATEGORIZBRITJE, DTMODIFIKIM, IDSTATUSDOK,ROW_NUMBER() OVER (PARTITION BY KODKATEGORIZBRITJE ORDER BY IDTRUPIKATEGORIZBRITJE desc) AS NR_RRESHTI1		
			FROM(		
			SELECT	koka.IDKOKAKATEGORIZBRITJE, KODKATEGORIZBRITJE, PERSHKRIMKATEGORIZBRITJE, koka.ZBRITJA, trupi.lloji  AS LLOJI,trupi.IDTRUPIKATEGORIZBRITJE,
								CASE WHEN koka.DTMODIFIKIMI IS NULL THEN koka.DTKRIJIMI ELSE koka.DTMODIFIKIMI END AS DTMODIFIKIM,koka.IDSTATUSDOK
								 FROM	T_KOKAKATEGORIZBRITJE koka  inner join T_TRUPIKATEGORIZBRITJE trupi  
									on koka.IDKOKAKATEGORIZBRITJE = trupi.IDKOKAKATEGORIZBRITJE
								INNER JOIN T_NDERMARJE ON T_NDERMARJE.IDNDERMARJE =  KOKA.IDNDERMARJE '

SET @SHPREHJE2 = '		WHERE	ISNULL(CASE WHEN koka.DTMODIFIKIMI IS NULL THEN koka.DTKRIJIMI ELSE koka.DTMODIFIKIMI END, ''01/01/1920'') > ''' +  @DTFUNDITLEXUAR + '''
								AND NDERMARJEKODI = ''' + @NDERMARRJEKOD + ''' 
								AND T_NDERMARJE.IDSTATUSDOK = 1
					 ) AS TRUPI
		 ) AS CHUNK  where NR_RRESHTI1 = 1
		 )as Kukureci 
'
SET @SHPREHJE3 = ' 
WHERE  NR_RRESHTI BETWEEN (' + @NRSEL + ' * ' + @NRCHUNK + ' - ' + @NRSEL + ' + 1) AND (' + @NRSEL + ' * ' + @NRCHUNK + ') 
'	
SET @SHPREHJE4 = ' 
ORDER BY DTMODIFIKIM 
' 

IF (@NRSEL > 0 AND  @NRCHUNK > 0)
BEGIN
  EXEC (@SHPREHJE + @SHPREHJE2 + @SHPREHJE3 + @SHPREHJE4)
  PRINT (@SHPREHJE + @SHPREHJE2 + @SHPREHJE3 + @SHPREHJE4)
END
ELSE
BEGIN 
  EXEC (@SHPREHJE + @SHPREHJE2 + @SHPREHJE4)
  PRINT (@SHPREHJE + @SHPREHJE2 +  @SHPREHJE4)
END 
END
GO
IF OBJECT_ID(N'dbo.prc_Integrim_lexoKlientGjendjePasDatesSeFundit') IS NOT NULL DROP PROCEDURE [dbo].[prc_Integrim_lexoKlientGjendjePasDatesSeFundit];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROCEDURE [dbo].[prc_Integrim_lexoKlientGjendjePasDatesSeFundit] (

	@NRSEL AS VARCHAR(MAX),
	@NRCHUNK AS VARCHAR(MAX),
	@DTFUNDITLEXUAR VARCHAR(MAX),
	@NDERMARRJEKOD T_KOD_VAR,
	@PERDORUES T_KOD_VAR
)
AS
BEGIN
DECLARE @SHPREHJE AS VARCHAR(MAX)
DECLARE @SHPREHJE2 AS VARCHAR(8000)
	DECLARE @SHPREHJE3 AS VARCHAR(8000)
	DECLARE @SHPREHJE4 AS VARCHAR(8000)
DECLARE @AUTORIZIM AS VARCHAR(8000)

IF(@PERDORUES <> '')	
	SET @AUTORIZIM = ' (T_KLIENTFURNITOR.IDKLIENTFURNITOR in (select IDLIDHESE  from  T_LIDHJEAUTORIZIM  where T_LIDHJEAUTORIZIM.IDSTATUSDOK=1 
		and IDAUTORIZIMEKOKA in (select IDAUTORIZIMKOKA  from T_AUTORIZIMTRUPI  where IDPERDORUESI=(SELECT IDPERDORUES FROM T_PERDORUESI WHERE IDSTATUSDOK=1 AND PERDORUESUSERNAME=''' + @PERDORUES + ''')) 
		and IDLLOJI in (select idllojbuxheti from T_LLOJBUXHETI  where KODLLOJBUXHETI=''KlientFurnitor''))
	 or T_KLIENTFURNITOR.IDKLIENTFURNITOR not in (select idlidhese from T_LIDHJEAUTORIZIM where IDLLOJI in (select idllojbuxheti from T_LLOJBUXHETI  where KODLLOJBUXHETI=''KlientFurnitor'') 
		and T_LIDHJEAUTORIZIM.IDSTATUSDOK=1)) AND '
ELSE SET @AUTORIZIM = ''

SET @SHPREHJE = '
	SELECT KODKLIENTFURNITOR, DETYRIMI, DETYRIMIMONBAZE, DTMODIFIKIM FROM (SELECT KODKLIENTFURNITOR, DETYRIMI, DETYRIMIMONBAZE, DTMODIFIKIM, ROW_NUMBER() OVER (ORDER BY DTMODIFIKIM, IDKLIENTFURNITOR) AS NR_RRESHTI FROM (SELECT T_KLIENTFURNITOR.IDKLIENTFURNITOR,  T_KLIENTFURNITOR.KODKLIENTFURNITOR
			,round((ISNULL(SUM(T_GJENDJEKF.VLPLUSGJENDJEKF),0)-ISNULL(SUM(T_GJENDJEKF.VLMINUSGJENDJEKF),0)),2) AS DETYRIMI
			,round((ISNULL(SUM(T_GJENDJEKF.VLPLUSMONEDHBAZE),0)-ISNULL(SUM(T_GJENDJEKF.VLMINUSMONEDHEBAZE),0)),2) AS DETYRIMIMONBAZE, 
			MAX(CASE WHEN ISNULL(T_GJENDJEKF.DTMODIFIKIMI, T_GJENDJEKF.DTKRIJIMI)  > ISNULL(T_KLIENTFURNITOR.DTMODIFIKIMI, T_KLIENTFURNITOR.DTKRIJIMI) THEN ISNULL(T_GJENDJEKF.DTMODIFIKIMI, T_GJENDJEKF.DTKRIJIMI)
			ELSE ISNULL(T_KLIENTFURNITOR.DTMODIFIKIMI, T_KLIENTFURNITOR.DTKRIJIMI)  END) AS DTMODIFIKIM '
	
SET @SHPREHJE2 = '
	FROM	T_KLIENTFURNITOR 
			INNER JOIN T_NDERMARJE ON T_NDERMARJE.IDNDERMARJE =  T_KLIENTFURNITOR.IDNDERMARJE
			INNER JOIN T_GJENDJEKF ON T_GJENDJEKF.IDKLIENTGJENDJEKF = T_KLIENTFURNITOR.IDKLIENTFURNITOR AND T_GJENDJEKF.IDSTATUSDOK = 1		

	WHERE ' + @AUTORIZIM + ' T_KLIENTFURNITOR.LLOJIKF = 1 AND T_KLIENTFURNITOR.IDSTATUSDOK<>2 AND NDERMARJEKODI = ''' + @NDERMARRJEKOD + ''' AND T_NDERMARJE.IDSTATUSDOK = 1 
	GROUP BY T_KLIENTFURNITOR.KODKLIENTFURNITOR, T_KLIENTFURNITOR.IDKLIENTFURNITOR  
	HAVING MAX(CASE WHEN ISNULL(T_GJENDJEKF.DTMODIFIKIMI, T_GJENDJEKF.DTKRIJIMI)  > ISNULL(T_KLIENTFURNITOR.DTMODIFIKIMI, T_KLIENTFURNITOR.DTKRIJIMI) THEN ISNULL(T_GJENDJEKF.DTMODIFIKIMI, T_GJENDJEKF.DTKRIJIMI)
			ELSE ISNULL(T_KLIENTFURNITOR.DTMODIFIKIMI, T_KLIENTFURNITOR.DTKRIJIMI)  END) >''' +  @DTFUNDITLEXUAR  + '''
	) AS TRUPI) AS CHUNK '
SET @SHPREHJE3 = ' WHERE  NR_RRESHTI BETWEEN (' + @NRSEL + ' * ' + @NRCHUNK + ' - ' + @NRSEL + ' + 1) AND (' + @NRSEL + ' * ' + @NRCHUNK + ') '	
SET @SHPREHJE4 = ' ORDER BY DTMODIFIKIM ' 

IF (@NRSEL > 0 AND  @NRCHUNK > 0)
BEGIN
  EXEC (@SHPREHJE + @SHPREHJE2 + @SHPREHJE3 + @SHPREHJE4)
  PRINT (@SHPREHJE + @SHPREHJE2 + @SHPREHJE3 + @SHPREHJE4)
END
ELSE
BEGIN 
  EXEC (@SHPREHJE + @SHPREHJE2 + @SHPREHJE4)
  PRINT (@SHPREHJE + @SHPREHJE2 +  @SHPREHJE4)
END 
END
GO
IF OBJECT_ID(N'dbo.prc_Integrim_lexoKlientPasDatesSeFundit') IS NOT NULL DROP PROCEDURE [dbo].[prc_Integrim_lexoKlientPasDatesSeFundit];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROCEDURE [dbo].[prc_Integrim_lexoKlientPasDatesSeFundit](
	@NRSEL AS VARCHAR(MAX),
	@NRCHUNK AS VARCHAR(MAX),
	@DTFUNDITLEXUAR VARCHAR(MAX),
	@NDERMARRJEKOD T_KOD_VAR,
	@PERDORUES T_KOD_VAR
)
AS
BEGIN
  --GJENERUAR NGA IMB SERVER API v2.1.0 GJATE UPGRADE
DECLARE @SHPREHJE AS VARCHAR(8000)
DECLARE @SHPREHJE1 AS VARCHAR(8000)
DECLARE @SHPREHJE2 AS VARCHAR(8000)
DECLARE @SHPREHJE3 AS VARCHAR(8000)
DECLARE @SHPREHJE4 AS VARCHAR(8000)
DECLARE @SHPREHJE5 AS VARCHAR(8000)
DECLARE @SHPREHJE6 AS VARCHAR(8000)
DECLARE @SHPREHJE7 AS VARCHAR(8000)
DECLARE @AUTORIZIM AS VARCHAR(8000)
DECLARE @JOAUTORIZIM AS VARCHAR(8000)
DECLARE @DATEMINIMALE datetime
SET @DATEMINIMALE = 0
IF(@PERDORUES <> '')	
begin
-- deklarojme kushtet e autorizimeve
	SET @AUTORIZIM = ' 
			AND (T_KLIENTFURNITOR.IDKLIENTFURNITOR in (select IDLIDHESE  from  T_LIDHJEAUTORIZIM  where T_LIDHJEAUTORIZIM.IDSTATUSDOK=1 
			AND IDAUTORIZIMEKOKA in (select IDAUTORIZIMKOKA  from T_AUTORIZIMTRUPI  where IDPERDORUESI=(SELECT IDPERDORUES FROM T_PERDORUESI WHERE IDSTATUSDOK=1 AND PERDORUESUSERNAME=''' + @PERDORUES + ''')) 
			AND IDLLOJI in (select idllojbuxheti from T_LLOJBUXHETI  where KODLLOJBUXHETI=''KlientFurnitor''))
			OR T_KLIENTFURNITOR.IDKLIENTFURNITOR not in (select idlidhese from T_LIDHJEAUTORIZIM where IDLLOJI in (select idllojbuxheti from T_LLOJBUXHETI  where KODLLOJBUXHETI=''KlientFurnitor'') 
			AND T_LIDHJEAUTORIZIM.IDSTATUSDOK=1)) AND T_NDERMARJE.IDSTATUSDOK = 1  '

	SET @JOAUTORIZIM ='
		    AND (T_KLIENTFURNITOR.IDKLIENTFURNITOR in (
		    select IDLIDHESE  from  T_LIDHJEAUTORIZIM  
			JOIN T_AUTORIZIMKOKA ON T_AUTORIZIMKOKA.IDAUTORIZIMEKOKA=T_LIDHJEAUTORIZIM.IDAUTORIZIMEKOKA
			JOIN T_AUTORIZIMTRUPI ON T_AUTORIZIMTRUPI.IDAUTORIZIMKOKA=T_AUTORIZIMKOKA.IDAUTORIZIMEKOKA
					INNER JOIN T_NDERMARJE ON T_AUTORIZIMKOKA.IDNDERMARJE = T_NDERMARJE.IDNDERMARJE
			WHERE T_AUTORIZIMTRUPI.IDPERDORUESI in (SELECT IDPERDORUES FROM T_PERDORUESI WHERE IDSTATUSDOK=1 AND PERDORUESUSERNAME=''' + @PERDORUES + ''') AND  T_NDERMARJE.NDERMARJEKODI=''' + @NDERMARRJEKOD + '''
			AND T_LIDHJEAUTORIZIM.IDSTATUSDOK=2 AND IDLLOJI in (select idllojbuxheti from T_LLOJBUXHETI  where KODLLOJBUXHETI=''KlientFurnitor''))

			OR (T_KLIENTFURNITOR.IDKLIENTFURNITOR  in (select IDLIDHESE  from  T_LIDHJEAUTORIZIM  
			JOIN T_AUTORIZIMKOKA ON T_AUTORIZIMKOKA.IDAUTORIZIMEKOKA=T_LIDHJEAUTORIZIM.IDAUTORIZIMEKOKA
			JOIN T_AUTORIZIMTRUPI ON T_AUTORIZIMTRUPI.IDAUTORIZIMKOKA=T_AUTORIZIMKOKA.IDAUTORIZIMEKOKA
			INNER JOIN T_NDERMARJE ON T_AUTORIZIMKOKA.IDNDERMARJE = T_NDERMARJE.IDNDERMARJE
			WHERE T_AUTORIZIMTRUPI.IDPERDORUESI not in (SELECT IDPERDORUES FROM T_PERDORUESI WHERE IDSTATUSDOK=1 AND PERDORUESUSERNAME=''' + @PERDORUES + ''') 
			AND  T_NDERMARJE.NDERMARJEKODI=''' + @NDERMARRJEKOD + '''
			AND T_LIDHJEAUTORIZIM.IDSTATUSDOK=1 AND IDLLOJI in (select idllojbuxheti from T_LLOJBUXHETI  where KODLLOJBUXHETI=''KlientFurnitor''))))  '
		end
ELSE 
begin
	SET @AUTORIZIM = ''
	SET @JOAUTORIZIM =''
end


SET @SHPREHJE = ' WITH TRUPIJASHTE AS (
SELECT	KODKLIENTFURNITOR, EMERKERKRIMIKF, EMERTIMIKF, NIPTKF, MONEDHAKOD, PERSHKRIMNIVELCMIMI, ZBRITJEANALITIKE, TELKF, EMAILKF,SHTETIKF,AUTONGARKESE, TIPIID, FAXKF, ADRESA, QYTETIKODI, KODKATEGORIZBRITJE, 
AKTIVKF, PERSHKRIMGRUPI1, PERSHKRIMGRUPI2, PERSHKRIMGRUPI3, KODNIVELZBRITJE, Agjentipare, Supervizori, DTMODIFIKIM, IDSTATUSDOK, LIMITBLLOKUES, LIMITPARALAJMERUES, CELKF, KOORDINATA, Sinkronizuar, CASE PROSPEKT WHEN 0 THEN ''false'' ELSE ''true'' END as PROSPEKT, KODIMOBILE, KODGRUP1, KODGRUP2,   ID, KODKFKRYESOR, BRUTONETONIVELCMIMI,
METODA ,TVSHKODI , NRTVSH , LICENCA , rk_kukureci , ROW_NUMBER() OVER(PARTITION BY TRUPIBRENDA.KODKLIENTFURNITOR  ORDER BY DTMODIFIKIM DESC) rk 
FROM
(
	SELECT   KODKLIENTFURNITOR, EMERKERKRIMIKF, EMERTIMIKF, NIPTKF, MONEDHAKOD, PERSHKRIMNIVELCMIMI, ZBRITJEANALITIKE, TELKF, EMAILKF,SHTETIKF,AUTONGARKESE, TIPIID, FAXKF, ADRESA, QYTETIKODI, KODKATEGORIZBRITJE, 
AKTIVKF, PERSHKRIMGRUPI1, PERSHKRIMGRUPI2, PERSHKRIMGRUPI3, KODNIVELZBRITJE, Agjentipare, Supervizori, DTMODIFIKIM, IDSTATUSDOK, LIMITBLLOKUES, LIMITPARALAJMERUES, CELKF, KOORDINATA, Sinkronizuar , PROSPEKT,  KODIMOBILE, KODGRUP1, KODGRUP2,   ID, KODKFKRYESOR, BRUTONETONIVELCMIMI, METODA, TVSHKODI , NRTVSH ,LICENCA
,ROW_NUMBER() OVER(PARTITION BY KUKURECI.KODKLIENTFURNITOR, DTMODIFIKIM ORDER BY IDSTATUSDOK ) rk_kukureci 
	FROM (

	SELECT T_KLIENTFURNITOR.IDKLIENTFURNITOR as ID, T_KLIENTFURNITOR.KODKLIENTFURNITOR, T_KLIENTFURNITOR.EMERKERKRIMIKF, T_KLIENTFURNITOR.EMERTIMIKF, T_KLIENTFURNITOR.NIPTKF, T_MONEDHA.MONEDHAKOD, T_NIVELCMIMI.KODNIVELCMIMI AS PERSHKRIMNIVELCMIMI, T_KLIENTFURNITOR.ZBRITJEANALITIKE, T_KLIENTFURNITOR.TELKF,
	T_KLIENTFURNITOR.EMAILKF,T_KLIENTFURNITOR.SHTETIKF,T_KLIENTFURNITOR.AUTONGARKESE, T_KLIENTFURNITOR.TIPIID, T_KLIENTFURNITOR.FAXKF, ADRESA, QYTETIKODI, KODKATEGORIZBRITJE, T_KLIENTFURNITOR.AKTIVKF, 
	LEFT(GRUPEKF1.PERSHKRIMGRUPI,50) AS PERSHKRIMGRUPI1, LEFT(GRUPEKF2.PERSHKRIMGRUPI,50) AS PERSHKRIMGRUPI2, LEFT(GRUPEKF3.PERSHKRIMGRUPI,50) AS PERSHKRIMGRUPI3, T_NIVELZBRITJE.KODNIVELZBRITJE, 
	 ISNULL(CASE WHEN ISNULL(CASE WHEN T_NIVELCMIMI.DTMODIFIKIMI IS NULL THEN T_NIVELCMIMI.DTKRIJIMI ELSE T_NIVELCMIMI.DTMODIFIKIMI END, ''01/01/1920'') 
	   > ISNULL(CASE WHEN T_KLIENTFURNITOR.DTMODIFIKIMI IS NULL THEN T_KLIENTFURNITOR.DTKRIJIMI ELSE T_KLIENTFURNITOR.DTMODIFIKIMI END, ''01/01/1920'') 
	   THEN ISNULL(CASE WHEN T_NIVELCMIMI.DTMODIFIKIMI IS NULL THEN T_NIVELCMIMI.DTKRIJIMI ELSE T_NIVELCMIMI.DTMODIFIKIMI END, ''01/01/1920'')
		 ELSE ISNULL(CASE WHEN T_KLIENTFURNITOR.DTMODIFIKIMI IS NULL THEN T_KLIENTFURNITOR.DTKRIJIMI ELSE T_KLIENTFURNITOR.DTMODIFIKIMI END, ''01/01/1920'') END, ''1/1/1920'') AS DTMODIFIKIM,
	AGJ1.KODIAGJENTSHITJE AS Agjentipare, AGJ2.KODIAGJENTSHITJE AS Supervizori, T_KLIENTFURNITOR.IDSTATUSDOK, T_KLIENTFURNITOR.LIMITBLLOKUES, T_KLIENTFURNITOR.LIMITPARALAJMERUES, T_KLIENTFURNITOR.CELKF, 
	T_KLIENTFURNITOR.KOORDINATA.STAsText() AS KOORDINATA, ''true'' as Sinkronizuar,  T_KLIENTFURNITOR.PROSPEKT, T_KLIENTFURNITOR.KODIMOBILE, GRUPEKF1.KODGRUPI as KODGRUP1, GRUPEKF2.KODGRUPI AS KODGRUP2, KFKRYESOR.IDKLIENTFURNITOR AS IDKFKRYESOR, KFKRYESOR.KODKLIENTFURNITOR AS KODKFKRYESOR, T_NIVELCMIMI.BRUTONETONIVELCMIMI, 
	CASE WHEN T_KLIENTFURNITOR.IDMETODA = 0 THEN ''Mirebesim'' 
		 WHEN T_KLIENTFURNITOR.IDMETODA = 4 THEN ''Kesh'' 
		 WHEN T_KLIENTFURNITOR.IDMETODA = 5 THEN ''Kesh'' 
		 WHEN T_KLIENTFURNITOR.IDMETODA = 6 THEN ''Kesh'' 
		 WHEN T_KLIENTFURNITOR.IDMETODA = 7 THEN ''Kesh'' 
		 WHEN T_KLIENTFURNITOR.IDMETODA = 8 THEN ''Arke'' 
		 WHEN T_KLIENTFURNITOR.IDMETODA = 9 THEN ''Karte Krediti'' 
		 WHEN T_KLIENTFURNITOR.IDMETODA = 10 THEN ''Kesh'' ELSE '''' END AS METODA ,T_TAKSAT.KODI AS TVSHKODI , T_KLIENTFURNITOR.NRTVSH ,T_KLIENTFURNITOR.LICENCA
	FROM T_KLIENTFURNITOR
	  INNER JOIN T_NDERMARJE ON T_NDERMARJE.IDNDERMARJE =  T_KLIENTFURNITOR.IDNDERMARJE
	  LEFT OUTER JOIN T_LLOGARI ON T_LLOGARI.IDLLOGARI = T_KLIENTFURNITOR.IDLLOGARI
	  LEFT OUTER JOIN T_MONEDHA ON T_MONEDHA.IDMONEDHA = T_LLOGARI.MONEDHA
	  LEFT OUTER JOIN T_NIVELCMIMI ON T_NIVELCMIMI.IDNIVELCMIMI = T_KLIENTFURNITOR.IDNIVELCMIMI
	  LEFT OUTER JOIN T_ADRESAKLIENTFURNITOR ON T_ADRESAKLIENTFURNITOR.IDKLIENTFURNITOR = T_KLIENTFURNITOR.IDKLIENTFURNITOR
	  LEFT OUTER JOIN T_QYTETI ON T_QYTETI.IDQYTETI = T_KLIENTFURNITOR.QYTETIKF '
SET @SHPREHJE1 = '  LEFT OUTER JOIN T_KOKAKATEGORIZBRITJE ON T_KOKAKATEGORIZBRITJE.IDKOKAKATEGORIZBRITJE = T_KLIENTFURNITOR.IDKATZBRITJE
	  LEFT OUTER JOIN T_GRUPEKF AS GRUPEKF1 ON GRUPEKF1.IDGRUPI = T_KLIENTFURNITOR.GRUPIM1KF
	  LEFT OUTER JOIN T_GRUPEKF AS GRUPEKF2 ON GRUPEKF2.IDGRUPI = T_KLIENTFURNITOR.GRUPIM2KF
	  LEFT OUTER JOIN T_GRUPEKF AS GRUPEKF3 ON GRUPEKF3.IDGRUPI = T_KLIENTFURNITOR.GRUPIM3KF
	  LEFT OUTER JOIN T_NIVELZBRITJE ON T_KLIENTFURNITOR.ZBRITJEANALITIKE = T_NIVELZBRITJE.IDNIVELZBRITJE
	  LEFT OUTER JOIN T_AGJENTSHITJE AGJ1 ON T_KLIENTFURNITOR.IDPERFAQESUESSHITJE=AGJ1.IDAGJENTSHITJE
	  LEFT OUTER JOIN T_AGJENTSHITJE AGJ2 ON T_KLIENTFURNITOR.IDPERFAQESUESSHITJE=AGJ2.IDAGJENTSHITJE
	  LEFT OUTER JOIN T_KLIENTFURNITOR KFKRYESOR ON T_KLIENTFURNITOR.IDKLIENTFURNITORKRYESOR= KFKRYESOR.IDKLIENTFURNITOR
	  LEFT OUTER JOIN T_TAKSAT ON T_TAKSAT.IDTAKSA = T_KLIENTFURNITOR.IDTVSH
	  LEFT OUTER JOIN  T_LIDHJEAUTORIZIM ON T_LIDHJEAUTORIZIM.IDLIDHESE=T_KLIENTFURNITOR.IDKLIENTFURNITOR
	  LEFT OUTER JOIN T_AUTORIZIMKOKA ON T_AUTORIZIMKOKA.IDAUTORIZIMEKOKA=T_LIDHJEAUTORIZIM.IDAUTORIZIMEKOKA

	WHERE  ISNULL(CASE WHEN ISNULL(CASE WHEN ISNULL(CASE WHEN T_NIVELCMIMI.DTMODIFIKIMI IS NULL THEN T_NIVELCMIMI.DTKRIJIMI ELSE T_NIVELCMIMI.DTMODIFIKIMI END, ''01/01/1920'') 
	   > ISNULL(CASE WHEN T_KLIENTFURNITOR.DTMODIFIKIMI IS NULL THEN T_KLIENTFURNITOR.DTKRIJIMI ELSE T_KLIENTFURNITOR.DTMODIFIKIMI END, ''01/01/1920'') 
	   THEN ISNULL(CASE WHEN T_NIVELCMIMI.DTMODIFIKIMI IS NULL THEN T_NIVELCMIMI.DTKRIJIMI ELSE T_NIVELCMIMI.DTMODIFIKIMI END, ''01/01/1920'')
		 ELSE ISNULL(CASE WHEN T_KLIENTFURNITOR.DTMODIFIKIMI IS NULL THEN T_KLIENTFURNITOR.DTKRIJIMI ELSE T_KLIENTFURNITOR.DTMODIFIKIMI END, ''01/01/1920'') END, ''1/1/1920'') >ISNULL(CASE WHEN T_AUTORIZIMKOKA.DTMODIFIKIMI IS NULL THEN T_AUTORIZIMKOKA.DTKRIJIMI ELSE T_AUTORIZIMKOKA.DTMODIFIKIMI END, ''01/01/1920'')
		  THEN ISNULL(CASE WHEN ISNULL(CASE WHEN T_NIVELCMIMI.DTMODIFIKIMI IS NULL THEN T_NIVELCMIMI.DTKRIJIMI ELSE T_NIVELCMIMI.DTMODIFIKIMI END, ''01/01/1920'') 
	   > ISNULL(CASE WHEN T_KLIENTFURNITOR.DTMODIFIKIMI IS NULL THEN T_KLIENTFURNITOR.DTKRIJIMI ELSE T_KLIENTFURNITOR.DTMODIFIKIMI END, ''01/01/1920'') 
	   THEN ISNULL(CASE WHEN T_NIVELCMIMI.DTMODIFIKIMI IS NULL THEN T_NIVELCMIMI.DTKRIJIMI ELSE T_NIVELCMIMI.DTMODIFIKIMI END, ''01/01/1920'')
		 ELSE ISNULL(CASE WHEN T_KLIENTFURNITOR.DTMODIFIKIMI IS NULL THEN T_KLIENTFURNITOR.DTKRIJIMI ELSE T_KLIENTFURNITOR.DTMODIFIKIMI END, ''01/01/1920'') END, ''1/1/1920'') ELSE ISNULL(CASE WHEN T_AUTORIZIMKOKA.DTMODIFIKIMI IS NULL THEN T_AUTORIZIMKOKA.DTKRIJIMI ELSE T_AUTORIZIMKOKA.DTMODIFIKIMI END, ''01/01/1920'') END,''1/1/1900'') > ''' + @DTFUNDITLEXUAR + '''
	  AND NDERMARJEKODI = ''' + @NDERMARRJEKOD + ''' AND T_NDERMARJE.IDSTATUSDOK = 1 AND  T_KLIENTFURNITOR.LLOJIKF = 1 '+@AUTORIZIM+' 
  '
    IF (CONVERT(datetime, @DTFUNDITLEXUAR) = @DATEMINIMALE)
	SET @SHPREHJE1 += ' AND T_KLIENTFURNITOR.IDSTATUSDOK=1 '

   IF(@PERDORUES <> '' AND CONVERT(datetime, @DTFUNDITLEXUAR) > @DATEMINIMALE)
	  SET @SHPREHJE2 = ' 
  UNION
		SELECT T_KLIENTFURNITOR.IDKLIENTFURNITOR, T_KLIENTFURNITOR.KODKLIENTFURNITOR, T_KLIENTFURNITOR.EMERKERKRIMIKF, T_KLIENTFURNITOR.EMERTIMIKF, T_KLIENTFURNITOR.NIPTKF, '''' MONEDHAKOD, 
		'''' PERSHKRIMNIVELCMIMI, T_KLIENTFURNITOR.ZBRITJEANALITIKE, T_KLIENTFURNITOR.TELKF,T_KLIENTFURNITOR.EMAILKF,T_KLIENTFURNITOR.SHTETIKF,T_KLIENTFURNITOR.AUTONGARKESE, T_KLIENTFURNITOR.TIPIID, T_KLIENTFURNITOR.FAXKF,'''' ADRESA,'''' QYTETIKODI,'''' KODKATEGORIZBRITJE, T_KLIENTFURNITOR.AKTIVKF, 
	'''' PERSHKRIMGRUPI1,'''' AS PERSHKRIMGRUPI2, '''' AS PERSHKRIMGRUPI3, '''' KODNIVELZBRITJE, ISNULL(CASE WHEN ISNULL(CASE WHEN T_NIVELCMIMI.DTMODIFIKIMI IS NULL THEN T_NIVELCMIMI.DTKRIJIMI ELSE T_NIVELCMIMI.DTMODIFIKIMI END, ''01/01/1920'') 
	   > ISNULL(CASE WHEN T_KLIENTFURNITOR.DTMODIFIKIMI IS NULL THEN T_KLIENTFURNITOR.DTKRIJIMI ELSE T_KLIENTFURNITOR.DTMODIFIKIMI END, ''01/01/1920'') 
	   THEN ISNULL(CASE WHEN T_NIVELCMIMI.DTMODIFIKIMI IS NULL THEN T_NIVELCMIMI.DTKRIJIMI ELSE T_NIVELCMIMI.DTMODIFIKIMI END, ''01/01/1920'')
		 ELSE ISNULL(CASE WHEN T_KLIENTFURNITOR.DTMODIFIKIMI IS NULL THEN T_KLIENTFURNITOR.DTKRIJIMI ELSE T_KLIENTFURNITOR.DTMODIFIKIMI END, ''01/01/1920'') END, ''1/1/1920'') AS DTMODIFIKIM,
	'''' Agjentipare, '''' Supervizori, 2 IDSTATUSDOK, T_KLIENTFURNITOR.LIMITBLLOKUES, T_KLIENTFURNITOR.LIMITPARALAJMERUES,
	 T_KLIENTFURNITOR.CELKF, 
		T_KLIENTFURNITOR.KOORDINATA.STAsText() AS KOORDINATA, ''true'' as Sinkronizuar,  T_KLIENTFURNITOR.PROSPEKT, T_KLIENTFURNITOR.KODIMOBILE, '''' KODGRUP1,
	'''' KODGRUP2, 0 IDKFKRYESOR, '''' KODKFKRYESOR, 0 BRUTONETONIVELCMIMI,
	 '''' METODA ,T_TAKSAT.KODI AS TVSHKODI  ,T_KLIENTFURNITOR.NRTVSH ,T_KLIENTFURNITOR.LICENCA 
	 FROM T_KLIENTFURNITOR
	  INNER JOIN T_NDERMARJE ON T_NDERMARJE.IDNDERMARJE =  T_KLIENTFURNITOR.IDNDERMARJE
	  LEFT OUTER JOIN T_NIVELCMIMI ON T_NIVELCMIMI.IDNIVELCMIMI = T_KLIENTFURNITOR.IDNIVELCMIMI
	  LEFT OUTER JOIN T_TAKSAT ON T_TAKSAT.IDTAKSA = T_KLIENTFURNITOR.IDTVSH
	  LEFT OUTER JOIN  T_LIDHJEAUTORIZIM ON T_LIDHJEAUTORIZIM.IDLIDHESE=T_KLIENTFURNITOR.IDKLIENTFURNITOR
	  LEFT OUTER JOIN T_AUTORIZIMKOKA ON T_AUTORIZIMKOKA.IDAUTORIZIMEKOKA=T_LIDHJEAUTORIZIM.IDAUTORIZIMEKOKA

	  WHERE  T_NDERMARJE.IDSTATUSDOK = 1 AND 
	  ISNULL(CASE WHEN ISNULL(CASE WHEN ISNULL(CASE WHEN T_NIVELCMIMI.DTMODIFIKIMI IS NULL THEN T_NIVELCMIMI.DTKRIJIMI ELSE T_NIVELCMIMI.DTMODIFIKIMI END, ''01/01/1920'') 
	   > ISNULL(CASE WHEN T_KLIENTFURNITOR.DTMODIFIKIMI IS NULL THEN T_KLIENTFURNITOR.DTKRIJIMI ELSE T_KLIENTFURNITOR.DTMODIFIKIMI END, ''01/01/1920'') 
	   THEN ISNULL(CASE WHEN T_NIVELCMIMI.DTMODIFIKIMI IS NULL THEN T_NIVELCMIMI.DTKRIJIMI ELSE T_NIVELCMIMI.DTMODIFIKIMI END, ''01/01/1920'')
		 ELSE ISNULL(CASE WHEN T_KLIENTFURNITOR.DTMODIFIKIMI IS NULL THEN T_KLIENTFURNITOR.DTKRIJIMI ELSE T_KLIENTFURNITOR.DTMODIFIKIMI END, ''01/01/1920'') END, ''1/1/1920'') >ISNULL(CASE WHEN T_AUTORIZIMKOKA.DTMODIFIKIMI IS NULL THEN T_AUTORIZIMKOKA.DTKRIJIMI ELSE T_AUTORIZIMKOKA.DTMODIFIKIMI END, ''01/01/1920'')
		  THEN ISNULL(CASE WHEN ISNULL(CASE WHEN T_NIVELCMIMI.DTMODIFIKIMI IS NULL THEN T_NIVELCMIMI.DTKRIJIMI ELSE T_NIVELCMIMI.DTMODIFIKIMI END, ''01/01/1920'') 
	   > ISNULL(CASE WHEN T_KLIENTFURNITOR.DTMODIFIKIMI IS NULL THEN T_KLIENTFURNITOR.DTKRIJIMI ELSE T_KLIENTFURNITOR.DTMODIFIKIMI END, ''01/01/1920'') 
	   THEN ISNULL(CASE WHEN T_NIVELCMIMI.DTMODIFIKIMI IS NULL THEN T_NIVELCMIMI.DTKRIJIMI ELSE T_NIVELCMIMI.DTMODIFIKIMI END, ''01/01/1920'')
		 ELSE ISNULL(CASE WHEN T_KLIENTFURNITOR.DTMODIFIKIMI IS NULL THEN T_KLIENTFURNITOR.DTKRIJIMI ELSE T_KLIENTFURNITOR.DTMODIFIKIMI END, ''01/01/1920'') END, ''1/1/1920'') ELSE ISNULL(CASE WHEN T_AUTORIZIMKOKA.DTMODIFIKIMI IS NULL THEN T_AUTORIZIMKOKA.DTKRIJIMI ELSE T_AUTORIZIMKOKA.DTMODIFIKIMI END, ''01/01/1920'') END,''1/1/1900'') > ''' + @DTFUNDITLEXUAR + '''
	  AND NDERMARJEKODI = ''' + @NDERMARRJEKOD + ''' 
	   AND T_KLIENTFURNITOR.LLOJIKF = 1 '+ @JOAUTORIZIM +'  
	   	 )KUKURECI
	 ) TRUPIBRENDA 
	) ' 

  ELSE
	  SET @SHPREHJE2='
)KUKURECI
 ) TRUPIBRENDA 
	) '

	SET @SHPREHJE3 = 'SELECT KODKLIENTFURNITOR, EMERKERKRIMIKF, EMERTIMIKF, NIPTKF, MONEDHAKOD, PERSHKRIMNIVELCMIMI, ZBRITJEANALITIKE, TELKF, EMAILKF,SHTETIKF,AUTONGARKESE, TIPIID, FAXKF, ADRESA, QYTETIKODI, KODKATEGORIZBRITJE, 
AKTIVKF, PERSHKRIMGRUPI1, PERSHKRIMGRUPI2, PERSHKRIMGRUPI3, KODNIVELZBRITJE, Agjentipare, Supervizori, DTMODIFIKIM, IDSTATUSDOK, LIMITBLLOKUES, LIMITPARALAJMERUES, CELKF, KOORDINATA, Sinkronizuar,PROSPEKT, KODIMOBILE, KODGRUP1, KODGRUP2,   ID, KODKFKRYESOR, BRUTONETONIVELCMIMI,   METODA , TVSHKODI ,NRTVSH ,LICENCA
FROM (SELECT KODKLIENTFURNITOR, EMERKERKRIMIKF, EMERTIMIKF, NIPTKF, MONEDHAKOD, PERSHKRIMNIVELCMIMI, ZBRITJEANALITIKE, TELKF, EMAILKF,SHTETIKF,AUTONGARKESE, TIPIID, FAXKF, ADRESA, QYTETIKODI, KODKATEGORIZBRITJE, 
AKTIVKF, PERSHKRIMGRUPI1, PERSHKRIMGRUPI2, PERSHKRIMGRUPI3, KODNIVELZBRITJE, Agjentipare, Supervizori, DTMODIFIKIM, IDSTATUSDOK, LIMITBLLOKUES, LIMITPARALAJMERUES, CELKF, KOORDINATA, Sinkronizuar, PROSPEKT, KODIMOBILE, KODGRUP1, KODGRUP2,  ID, KODKFKRYESOR, BRUTONETONIVELCMIMI, ROW_NUMBER() OVER (ORDER BY DTMODIFIKIM, ID) AS NR_RRESHTI, METODA ,TVSHKODI ,NRTVSH ,LICENCA
FROM (
 '
 --selektojme vetem rreshtin e pare per cdo grupim
SET @SHPREHJE4='
				Select  KODKLIENTFURNITOR, EMERKERKRIMIKF, EMERTIMIKF, NIPTKF, MONEDHAKOD, PERSHKRIMNIVELCMIMI, ZBRITJEANALITIKE, TELKF, EMAILKF,SHTETIKF,AUTONGARKESE, TIPIID, FAXKF, ADRESA, QYTETIKODI, KODKATEGORIZBRITJE, 
						AKTIVKF, PERSHKRIMGRUPI1, PERSHKRIMGRUPI2, PERSHKRIMGRUPI3, KODNIVELZBRITJE, Agjentipare, Supervizori, DTMODIFIKIM, IDSTATUSDOK, LIMITBLLOKUES, LIMITPARALAJMERUES, CELKF, 
						KOORDINATA, Sinkronizuar, PROSPEKT, KODIMOBILE, KODGRUP1, KODGRUP2,   ID, KODKFKRYESOR, BRUTONETONIVELCMIMI,  METODA ,TVSHKODI ,NRTVSH ,LICENCA
  FROM
					TRUPIJASHTE t
					WHERE t.rk=1 AND t.rk_kukureci=1' 
SET @SHPREHJE5 =' ) AS TRUPI ) AS CHUNK '

SET @SHPREHJE6 = ' WHERE  NR_RRESHTI BETWEEN (' + @NRSEL + ' * ' + @NRCHUNK + ' - ' + @NRSEL + ' + 1) AND (' + @NRSEL + ' * ' + @NRCHUNK + ') '	
SET @SHPREHJE7 = ' ORDER BY DTMODIFIKIM ' 

IF (@NRSEL > 0 AND  @NRCHUNK > 0)
BEGIN
  EXEC  (@SHPREHJE+ @SHPREHJE1 + @SHPREHJE2  + @SHPREHJE3 + @SHPREHJE4+ @SHPREHJE5 + @SHPREHJE6 + @SHPREHJE7)
  PRINT (@SHPREHJE+@SHPREHJE1 + @SHPREHJE2  + @SHPREHJE3 + @SHPREHJE4+ @SHPREHJE5 + @SHPREHJE6 + @SHPREHJE7)
END
ELSE
BEGIN 
  EXEC  (@SHPREHJE+@SHPREHJE1 + @SHPREHJE2 +  @SHPREHJE3+  @SHPREHJE4 +  @SHPREHJE5  + @SHPREHJE7)
  PRINT (@SHPREHJE)
  PRINT (@SHPREHJE1)
  PRINT (@SHPREHJE2)
  PRINT (@SHPREHJE3)
  PRINT (@SHPREHJE4)
  PRINT (@SHPREHJE5)
  PRINT (@SHPREHJE7)
END 
END
GO
IF OBJECT_ID(N'dbo.prc_Integrim_lexoKonfigAmbjentePasDatesSeFundit') IS NOT NULL DROP PROCEDURE [dbo].[prc_Integrim_lexoKonfigAmbjentePasDatesSeFundit];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROCEDURE [dbo].[prc_Integrim_lexoKonfigAmbjentePasDatesSeFundit] (
	@NRSEL AS VARCHAR(MAX),
	@NRCHUNK AS VARCHAR(MAX),
	@DTFUNDITLEXUAR AS VARCHAR(MAX),
	@NDERMARRJEKOD T_KOD_VAR,
	@PERDORUES T_KOD_VAR
)
AS
BEGIN

DECLARE @SHPREHJE AS VARCHAR(8000)
DECLARE @SHPREHJE1 AS VARCHAR(8000)
DECLARE @SHPREHJE2 AS VARCHAR(8000)
DECLARE @SHPREHJE3 AS VARCHAR(8000)
DECLARE @SHPREHJE4 AS VARCHAR(8000)	
DECLARE @SHPREHJE5 AS VARCHAR(8000)
DECLARE @SHPREHJE6 AS VARCHAR(8000)
DECLARE @SHPREHJE7 AS VARCHAR(8000)
DECLARE @AUTORIZIM AS VARCHAR(8000)
DECLARE @JOAUTORIZIM AS VARCHAR(8000)
DECLARE @DATEMINIMALE datetime
SET @DATEMINIMALE = 0
IF(@PERDORUES <> '')	
begin
-- deklarojme kushtet e autorizimeve
	SET @AUTORIZIM = ' 
			AND (IDKONFIGAMBJENTE in (select IDLIDHESE  from  T_LIDHJEAUTORIZIM  where T_LIDHJEAUTORIZIM.IDSTATUSDOK=1 
			AND IDAUTORIZIMEKOKA in (select IDAUTORIZIMKOKA  from T_AUTORIZIMTRUPI  where IDPERDORUESI=(SELECT IDPERDORUES FROM T_PERDORUESI WHERE IDSTATUSDOK=1 AND PERDORUESUSERNAME=''' + @PERDORUES + ''')) 
			AND IDLLOJI in (select idllojbuxheti from T_LLOJBUXHETI  where KODLLOJBUXHETI=''KonfigurimDok'') )
			OR IDKONFIGAMBJENTE not in (select idlidhese from T_LIDHJEAUTORIZIM where IDLLOJI in (select idllojbuxheti from T_LLOJBUXHETI  where KODLLOJBUXHETI=''KonfigurimDok'') 
			AND T_LIDHJEAUTORIZIM.IDSTATUSDOK=1)) AND T_NDERMARJE.IDSTATUSDOK = 1  '

	SET @JOAUTORIZIM ='
		    AND (IDKONFIGAMBJENTE in (
		    select IDLIDHESE  from  T_LIDHJEAUTORIZIM  
			JOIN T_AUTORIZIMKOKA ON T_AUTORIZIMKOKA.IDAUTORIZIMEKOKA=T_LIDHJEAUTORIZIM.IDAUTORIZIMEKOKA
			JOIN T_AUTORIZIMTRUPI ON T_AUTORIZIMTRUPI.IDAUTORIZIMKOKA=T_AUTORIZIMKOKA.IDAUTORIZIMEKOKA
					INNER JOIN T_NDERMARJE ON T_AUTORIZIMKOKA.IDNDERMARJE = T_NDERMARJE.IDNDERMARJE
			WHERE T_AUTORIZIMTRUPI.IDPERDORUESI in (SELECT IDPERDORUES FROM T_PERDORUESI WHERE IDSTATUSDOK=1 AND PERDORUESUSERNAME=''' + @PERDORUES + ''') AND  T_NDERMARJE.NDERMARJEKODI=''' + @NDERMARRJEKOD + '''
			AND T_LIDHJEAUTORIZIM.IDSTATUSDOK=2 AND IDLLOJI in (select idllojbuxheti from T_LLOJBUXHETI  where KODLLOJBUXHETI=''KonfigurimDok'')  )

			OR (IDKONFIGAMBJENTE  in (select IDLIDHESE  from  T_LIDHJEAUTORIZIM  
			JOIN T_AUTORIZIMKOKA ON T_AUTORIZIMKOKA.IDAUTORIZIMEKOKA=T_LIDHJEAUTORIZIM.IDAUTORIZIMEKOKA
			JOIN T_AUTORIZIMTRUPI ON T_AUTORIZIMTRUPI.IDAUTORIZIMKOKA=T_AUTORIZIMKOKA.IDAUTORIZIMEKOKA
			INNER JOIN T_NDERMARJE ON T_AUTORIZIMKOKA.IDNDERMARJE = T_NDERMARJE.IDNDERMARJE
			WHERE T_AUTORIZIMTRUPI.IDPERDORUESI not in (SELECT IDPERDORUES FROM T_PERDORUESI WHERE IDSTATUSDOK=1 AND PERDORUESUSERNAME=''' + @PERDORUES + ''') 
			AND  T_NDERMARJE.NDERMARJEKODI=''' + @NDERMARRJEKOD + '''
			AND T_LIDHJEAUTORIZIM.IDSTATUSDOK=1 AND IDLLOJI in (select idllojbuxheti from T_LLOJBUXHETI  where KODLLOJBUXHETI=''KonfigurimDok'') )))  '
		end
ELSE 
begin
	SET @AUTORIZIM = ''
	SET @JOAUTORIZIM =''
	end

SET @SHPREHJE = '
 WITH TRUPIJASHTE AS (
	SELECT  IDKONFIGAMBJENTE, KODKONFIGAMBJENTE, PERSHKRIMKONFIGAMBJENTE, KODKATEGORIE, IDNIVEL, IDKATDOK, RADHA, DTMODIFIKIM, IDSTATUSDOK,rk_kukureci , ROW_NUMBER() OVER(PARTITION BY KODKONFIGAMBJENTE   ORDER BY DTMODIFIKIM DESC ) rk
	  FROM(SELECT  IDKONFIGAMBJENTE, KODKONFIGAMBJENTE, PERSHKRIMKONFIGAMBJENTE, KODKATEGORIE, IDNIVEL, IDKATDOK, RADHA, DTMODIFIKIM, IDSTATUSDOK , ROW_NUMBER() OVER(PARTITION BY KODKONFIGAMBJENTE,DTMODIFIKIM   ORDER BY  IDSTATUSDOK ) rk_kukureci
	  FROM (

SELECT IDKONFIGAMBJENTE, KODKONFIGAMBJENTE, PERSHKRIMKONFIGAMBJENTE,  T_NIVELREGJISTRIMI.KODI as KODKATEGORIE, T_KONFIGAMBJENTE.IDNIVEL, T_KONFIGAMBJENTE.IDKATDOK, T_KONFIGAMBJENTE.RADHA,
CASE WHEN T_KONFIGAMBJENTE.DTMODIFIKIMI IS NULL THEN T_KONFIGAMBJENTE.DTKRIJIMI ELSE T_KONFIGAMBJENTE.DTMODIFIKIMI END AS DTMODIFIKIM, T_KONFIGAMBJENTE.IDSTATUSDOK
FROM T_KONFIGAMBJENTE
	INNER JOIN T_NIVELREGJISTRIMI ON T_KONFIGAMBJENTE.IDNIVEL=T_NIVELREGJISTRIMI.IDNIVEL
	INNER JOIN T_NDERMARJE ON T_NDERMARJE.IDNDERMARJE =  T_KONFIGAMBJENTE.IDNDERMARJE 
	LEFT OUTER JOIN  T_LIDHJEAUTORIZIM ON T_LIDHJEAUTORIZIM.IDLIDHESE=T_KONFIGAMBJENTE.IDKONFIGAMBJENTE
	LEFT OUTER JOIN T_AUTORIZIMKOKA ON T_AUTORIZIMKOKA.IDAUTORIZIMEKOKA=T_LIDHJEAUTORIZIM.IDAUTORIZIMEKOKA '
SET @SHPREHJE1 = '
 WHERE ISNULL(CASE WHEN ISNULL(CASE WHEN T_KONFIGAMBJENTE.DTMODIFIKIMI IS NULL THEN T_KONFIGAMBJENTE.DTKRIJIMI ELSE T_KONFIGAMBJENTE.DTMODIFIKIMI END, ''01/01/1920'')>ISNULL(CASE WHEN T_AUTORIZIMKOKA.DTMODIFIKIMI IS NULL THEN T_AUTORIZIMKOKA.DTKRIJIMI ELSE T_AUTORIZIMKOKA.DTMODIFIKIMI END, ''01/01/1920'') 
	THEN 
ISNULL(CASE WHEN T_KONFIGAMBJENTE.DTMODIFIKIMI IS NULL THEN T_KONFIGAMBJENTE.DTKRIJIMI ELSE T_KONFIGAMBJENTE.DTMODIFIKIMI END, ''01/01/1920'')
ELSE ISNULL(CASE WHEN T_AUTORIZIMKOKA.DTMODIFIKIMI IS NULL THEN T_AUTORIZIMKOKA.DTKRIJIMI ELSE T_AUTORIZIMKOKA.DTMODIFIKIMI END, ''01/01/1920'') END,''1/1/1900'') > ''' + @DTFUNDITLEXUAR + '''
	AND T_KONFIGAMBJENTE.LLOJI IN (2, 3) AND NDERMARJEKODI = ''' + @NDERMARRJEKOD + ''' AND T_NDERMARJE.IDSTATUSDOK = 1 AND T_KONFIGAMBJENTE.IDKATDOK IN (1, 2, 3, 6,135) AND T_NIVELREGJISTRIMI.IDSTATUSDOK=1 AND T_NIVELREGJISTRIMI.IDNDERMARRJE=T_NDERMARJE.IDNDERMARJE
	'+@AUTORIZIM+' '

	   IF (CONVERT(datetime, @DTFUNDITLEXUAR) = @DATEMINIMALE)
	SET @SHPREHJE1 += ' AND T_KONFIGAMBJENTE.IDSTATUSDOK=1 '
	
 IF(@PERDORUES <> '' AND CONVERT(datetime, @DTFUNDITLEXUAR) > @DATEMINIMALE)
	  SET @SHPREHJE2 = ' UNION 
	SELECT IDKONFIGAMBJENTE, KODKONFIGAMBJENTE, PERSHKRIMKONFIGAMBJENTE,  T_NIVELREGJISTRIMI.KODI as KODKATEGORIE, T_KONFIGAMBJENTE.IDNIVEL, T_KONFIGAMBJENTE.IDKATDOK, T_KONFIGAMBJENTE.RADHA,
CASE WHEN T_KONFIGAMBJENTE.DTMODIFIKIMI IS NULL THEN T_KONFIGAMBJENTE.DTKRIJIMI ELSE T_KONFIGAMBJENTE.DTMODIFIKIMI END AS DTMODIFIKIM, 2 IDSTATUSDOK
FROM T_KONFIGAMBJENTE
	INNER JOIN T_NIVELREGJISTRIMI ON T_KONFIGAMBJENTE.IDNIVEL=T_NIVELREGJISTRIMI.IDNIVEL
	INNER JOIN T_NDERMARJE ON T_NDERMARJE.IDNDERMARJE =  T_KONFIGAMBJENTE.IDNDERMARJE  
	LEFT OUTER JOIN  T_LIDHJEAUTORIZIM ON T_LIDHJEAUTORIZIM.IDLIDHESE=T_KONFIGAMBJENTE.IDKONFIGAMBJENTE
	LEFT OUTER JOIN T_AUTORIZIMKOKA ON T_AUTORIZIMKOKA.IDAUTORIZIMEKOKA=T_LIDHJEAUTORIZIM.IDAUTORIZIMEKOKA 
	 WHERE ISNULL(CASE WHEN ISNULL(CASE WHEN T_KONFIGAMBJENTE.DTMODIFIKIMI IS NULL THEN T_KONFIGAMBJENTE.DTKRIJIMI ELSE T_KONFIGAMBJENTE.DTMODIFIKIMI END, ''01/01/1920'')>ISNULL(CASE WHEN T_AUTORIZIMKOKA.DTMODIFIKIMI IS NULL THEN T_AUTORIZIMKOKA.DTKRIJIMI ELSE T_AUTORIZIMKOKA.DTMODIFIKIMI END, ''01/01/1920'') 
	THEN 
ISNULL(CASE WHEN T_KONFIGAMBJENTE.DTMODIFIKIMI IS NULL THEN T_KONFIGAMBJENTE.DTKRIJIMI ELSE T_KONFIGAMBJENTE.DTMODIFIKIMI END, ''01/01/1920'')
ELSE ISNULL(CASE WHEN T_AUTORIZIMKOKA.DTMODIFIKIMI IS NULL THEN T_AUTORIZIMKOKA.DTKRIJIMI ELSE T_AUTORIZIMKOKA.DTMODIFIKIMI END, ''01/01/1920'') END,''1/1/1900'') > ''' + @DTFUNDITLEXUAR + '''
	AND T_KONFIGAMBJENTE.LLOJI IN (2, 3) AND NDERMARJEKODI = ''' + @NDERMARRJEKOD + ''' AND T_NDERMARJE.IDSTATUSDOK = 1 AND T_KONFIGAMBJENTE.IDKATDOK IN (1, 2, 3, 6,135) AND T_NIVELREGJISTRIMI.IDSTATUSDOK=1 AND T_NIVELREGJISTRIMI.IDNDERMARRJE=T_NDERMARJE.IDNDERMARJE
	'+@JOAUTORIZIM+' 	
	 )KUKURECI
	) TRUPIBRENDA 
	) ' 

  ELSE
	  SET @SHPREHJE2='
	   )KUKURECI ) TRUPIBRENDA 
	)'
	
	SET @SHPREHJE3 = 'SELECT IDKONFIGAMBJENTE ID, KODKONFIGAMBJENTE, PERSHKRIMKONFIGAMBJENTE, KODKATEGORIE, IDNIVEL, IDKATDOK, RADHA, DTMODIFIKIM, IDSTATUSDOK FROM 

(SELECT IDKONFIGAMBJENTE, KODKONFIGAMBJENTE, PERSHKRIMKONFIGAMBJENTE, KODKATEGORIE, IDNIVEL, IDKATDOK, RADHA, DTMODIFIKIM, IDSTATUSDOK, ROW_NUMBER() OVER (ORDER BY DTMODIFIKIM, IDKONFIGAMBJENTE) AS NR_RRESHTI FROM 
 (
 '
 --selektojme vetem rreshtin e pare per cdo grupim
SET @SHPREHJE4='
				SELECT IDKONFIGAMBJENTE , KODKONFIGAMBJENTE, PERSHKRIMKONFIGAMBJENTE, KODKATEGORIE, IDNIVEL, IDKATDOK, RADHA, DTMODIFIKIM, IDSTATUSDOK FROM
					TRUPIJASHTE t
					WHERE t.rk=1 AND t.RK_KUKURECI=1' 


SET @SHPREHJE5 =' 	) AS TRUPI ) AS CHUNK '
SET @SHPREHJE6 = ' WHERE  NR_RRESHTI BETWEEN (' + @NRSEL + ' * ' + @NRCHUNK + ' - ' + @NRSEL + ' + 1) AND (' + @NRSEL + ' * ' + @NRCHUNK + ') '	
SET @SHPREHJE7 = ' ORDER BY DTMODIFIKIM ' 



IF (@NRSEL > 0 AND  @NRCHUNK > 0)
BEGIN
  EXEC  (@SHPREHJE+@SHPREHJE1 + @SHPREHJE2  + @SHPREHJE3 + @SHPREHJE4+ @SHPREHJE5 + @SHPREHJE6 + @SHPREHJE7)
  PRINT (@SHPREHJE + @SHPREHJE1 + @SHPREHJE2  + @SHPREHJE3 + @SHPREHJE4+ @SHPREHJE5 + @SHPREHJE6 + @SHPREHJE7)
END
ELSE
BEGIN 
  EXEC  (@SHPREHJE +@SHPREHJE1 + @SHPREHJE2 +  @SHPREHJE3+  @SHPREHJE4 +  @SHPREHJE5  + @SHPREHJE7)
  PRINT (@SHPREHJE +@SHPREHJE1 + @SHPREHJE2 +  @SHPREHJE3+  @SHPREHJE4 +  @SHPREHJE5  + @SHPREHJE7)
END 
END
GO
IF OBJECT_ID(N'dbo.prc_Integrim_lexoKonfigurimeKasa') IS NOT NULL DROP PROCEDURE [dbo].[prc_Integrim_lexoKonfigurimeKasa];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROCEDURE [dbo].[prc_Integrim_lexoKonfigurimeKasa] (
	@NRSEL AS VARCHAR(MAX),
	@NRCHUNK AS VARCHAR(MAX),
	@DTFUNDITLEXUAR VARCHAR(MAX),
	@NDERMARRJEKOD T_KOD_VAR,
	@PERDORUES T_KOD_VAR
)
AS
BEGIN

DECLARE @SHPREHJE AS VARCHAR(8000)
DECLARE @SHPREHJE2 AS VARCHAR(8000)
DECLARE @SHPREHJE3 AS VARCHAR(8000)


SET @SHPREHJE = 'SELECT IDKONFIGURIMI ,PERSHKRIMKASE, DTMODIFIKIM, KODI, IDVLERAKONFIGUIMIKASA IDVLERAKONFIGURIMIKASA,  VLERA, PERSHKRIMI,IDSTATUSDOK
from (select  v.IDKONFIGURIMI,K.PERSHKRIMI as PERSHKRIMKASE,CASE WHEN k.DTMODIFIKIMI IS NULL THEN k.DTKRIJIMI ELSE k.DTMODIFIKIMI END AS DTMODIFIKIM, KODI, IDVLERAKONFIGUIMIKASA,  VLERA, O.PERSHKRIMI , k.IDSTATUSDOK ,ROW_NUMBER() OVER (ORDER BY k.DTMODIFIKIMi) AS NR_RRESHTI 
from T_KONFIGURIMKASA k INNER JOIN T_VLERAKONFIGURIMIKASA v
on k.IDKONFIGURIMI = v.IDKONFIGURIMI 
INNER JOIN T_OPSIONEKONFIGURIMIKASA o on o.IDOPSIONI = v.IDOPSIONI  
 '
SET @SHPREHJE2 = '  
  INNER JOIN T_NDERMARJE ON T_NDERMARJE.IDNDERMARJE =  k.IDNDERMARJE
  WHERE ISNULL(CASE WHEN k.DTMODIFIKIMI IS NULL THEN k.DTKRIJIMI ELSE k.DTMODIFIKIMI END, ''01/01/1920'') > ''' +  @DTFUNDITLEXUAR  + ''' 
  AND NDERMARJEKODI = ''' + @NDERMARRJEKOD + ''' AND T_NDERMARJE.IDSTATUSDOK = 1 and KODI is not null AND k.IDSTATUSDOK=1 ) AS TRUPI '
  SET @SHPREHJE3 = ' where  NR_RRESHTI BETWEEN (' + @NRSEL + ' * ' + @NRCHUNK + ' - ' + @NRSEL + ' + 1) AND (' + @NRSEL + ' * ' + @NRCHUNK + ')  '	



 
IF (@NRSEL > 0 AND  @NRCHUNK > 0)
BEGIN
  EXEC (@SHPREHJE + @SHPREHJE2 + @SHPREHJE3 )
  PRINT (@SHPREHJE + @SHPREHJE2 + @SHPREHJE3 )
END
ELSE
BEGIN 
  EXEC (@SHPREHJE + @SHPREHJE2)
  PRINT (@SHPREHJE + @SHPREHJE2 )
END 

END
GO
IF OBJECT_ID(N'dbo.prc_Integrim_lexoKushtePerLlojDokumentash') IS NOT NULL DROP PROCEDURE [dbo].[prc_Integrim_lexoKushtePerLlojDokumentash];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE procedure [dbo].[prc_Integrim_lexoKushtePerLlojDokumentash] (
  	@NRSEL AS VARCHAR(MAX),
	@NRCHUNK AS VARCHAR(MAX),
	@DTFUNDITLEXUAR VARCHAR(MAX),
	@PERDORUES T_KOD_VAR,
	@NDERMARRJEKOD AS VARCHAR(MAX)
)
AS

BEGIN
DECLARE @SHPREHJE AS VARCHAR(8000)
DECLARE @SHPREHJE2 AS VARCHAR(8000)

IF(@NRSEL <> '' AND @NRSEL > 0)
	SET @NRSEL = 'TOP ' + @NRSEL
ELSE SET @NRSEL=''

	SET @SHPREHJE = 'SELECT ' + @NRSEL + ' IDKUSHTEMPLATE,T_KONFIGAMBJENTE.IDKONFIGAMBJENTE, KODKONFIGAMBJENTE, KODI as KODIKONFIGURIMIT, PERSHKRIMI as PERSHKRIMIKONFIGURIMIT, ALTERNATIVA,a.VLERA
					  from [T_KUSHTEMPLATE] JOIN 
					  T_KUSHTE ON T_KUSHTEMPLATE.IDKUSHT=T_KUSHTE.IDKUSHT
					  JOIN T_KONFIGAMBJENTE ON T_KONFIGAMBJENTE.IDKONFIGAMBJENTE=T_KUSHTEMPLATE.IDKONFIGAMBJENTE
					  INNER JOIN T_NDERMARJE ON T_NDERMARJE.IDNDERMARJE =  T_KONFIGAMBJENTE.IDNDERMARJE
					  INNER JOIN T_ALTERNATIVAKUSHTI ON T_ALTERNATIVAKUSHTI.IDALTERNATIVEKUSHTI=T_KUSHTEMPLATE.VLERA
					  		  left join T_ALTERNATIVAKUSHTI_MINIMUM_SHITJE a on  T_KUSHTEMPLATE.VLERA= a.IDALTERNATIVAMINSHITJE and T_KUSHTE.KODI = ''PVMPDMVP'' '
	SET @SHPREHJE2 = ' WHERE NDERMARJEKODI=''' + @NDERMARRJEKOD + ''' AND IDKATDOK IN (1, 2, 3, 6 ,135)
					   AND  (T_KONFIGAMBJENTE.IDKONFIGAMBJENTE IN (SELECT IDLIDHESE  FROM  T_LIDHJEAUTORIZIM  WHERE IDAUTORIZIMEKOKA  
								IN (SELECT IDAUTORIZIMKOKA FROM T_AUTORIZIMTRUPI WHERE IDPERDORUESI=(SELECT IDPERDORUES FROM T_PERDORUESI WHERE IDSTATUSDOK=1 AND PERDORUESUSERNAME=''' + @PERDORUES + ''')) 
								AND T_LIDHJEAUTORIZIM.IDSTATUSDOK=1
								AND IDLLOJI IN (SELECT idllojbuxheti FROM T_LLOJBUXHETI  WHERE KODLLOJBUXHETI=''KonfigurimDok''))
								OR T_KONFIGAMBJENTE.IDKONFIGAMBJENTE  NOT IN (SELECT IDLIDHESE FROM T_LIDHJEAUTORIZIM WHERE IDLLOJI 
								IN (SELECT IDLLOJBUXHETI FROM T_LLOJBUXHETI  WHERE KODLLOJBUXHETI=''KonfigurimDok'') AND T_LIDHJEAUTORIZIM.IDSTATUSDOK=1)) '

			EXEC (@SHPREHJE + @SHPREHJE2)	  
			PRINT(@SHPREHJE + @SHPREHJE2)
	END
GO
IF OBJECT_ID(N'dbo.prc_Integrim_lexoMagazinatPasDatesSeFundit') IS NOT NULL DROP PROCEDURE [dbo].[prc_Integrim_lexoMagazinatPasDatesSeFundit];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROCEDURE [dbo].[prc_Integrim_lexoMagazinatPasDatesSeFundit] (
	@NRSEL AS VARCHAR(MAX),
	@NRCHUNK AS VARCHAR(MAX),
	@DTFUNDITLEXUAR VARCHAR(MAX),
	@NDERMARRJEKOD T_KOD_VAR,
	@PERDORUES T_KOD_VAR
)
AS
BEGIN
DECLARE @SHPREHJE1 AS VARCHAR(8000)
DECLARE @SHPREHJE2 AS VARCHAR(8000)
DECLARE @SHPREHJE3 AS VARCHAR(8000)
DECLARE @SHPREHJE4 AS VARCHAR(8000)
DECLARE @SHPREHJE5 AS VARCHAR(8000)
DECLARE @SHPREHJE6 AS VARCHAR(8000)
DECLARE @SHPREHJE7 AS VARCHAR(8000)
DECLARE @AUTORIZIM AS VARCHAR(8000)
DECLARE @JOAUTORIZIM AS VARCHAR(8000)
DECLARE @DATEMINIMALE datetime
SET @DATEMINIMALE = 0

IF(@PERDORUES <> '')	
begin
-- deklarojme kushtet e autorizimeve
	SET @AUTORIZIM = ' 
			AND (T_NJESIADMINISTRATIVE.IDNJESIADM in (select IDLIDHESE  from  T_LIDHJEAUTORIZIM  where T_LIDHJEAUTORIZIM.IDSTATUSDOK=1 
			AND IDAUTORIZIMEKOKA in (select IDAUTORIZIMKOKA  from T_AUTORIZIMTRUPI  where IDPERDORUESI=(SELECT IDPERDORUES FROM T_PERDORUESI WHERE IDSTATUSDOK=1 AND PERDORUESUSERNAME=''' + @PERDORUES + ''')) 
			AND IDLLOJI in (select idllojbuxheti from T_LLOJBUXHETI  where KODLLOJBUXHETI=''Magazina'') )
			OR T_NJESIADMINISTRATIVE.IDNJESIADM not in (select idlidhese from T_LIDHJEAUTORIZIM where IDLLOJI in (select idllojbuxheti from T_LLOJBUXHETI  where KODLLOJBUXHETI=''Magazina'') 
			AND T_LIDHJEAUTORIZIM.IDSTATUSDOK=1)) AND T_NDERMARJE.IDSTATUSDOK = 1  '

	SET @JOAUTORIZIM ='
		    AND (T_NJESIADMINISTRATIVE.IDNJESIADM in (
		    select IDLIDHESE  from  T_LIDHJEAUTORIZIM  
			JOIN T_AUTORIZIMKOKA ON T_AUTORIZIMKOKA.IDAUTORIZIMEKOKA=T_LIDHJEAUTORIZIM.IDAUTORIZIMEKOKA
			JOIN T_AUTORIZIMTRUPI ON T_AUTORIZIMTRUPI.IDAUTORIZIMKOKA=T_AUTORIZIMKOKA.IDAUTORIZIMEKOKA
					INNER JOIN T_NDERMARJE ON T_AUTORIZIMKOKA.IDNDERMARJE = T_NDERMARJE.IDNDERMARJE
			WHERE T_AUTORIZIMTRUPI.IDPERDORUESI in (SELECT IDPERDORUES FROM T_PERDORUESI WHERE IDSTATUSDOK=1 AND PERDORUESUSERNAME=''' + @PERDORUES + ''') AND  T_NDERMARJE.NDERMARJEKODI=''' + @NDERMARRJEKOD + '''
			AND T_LIDHJEAUTORIZIM.IDSTATUSDOK=2 AND IDLLOJI in (select idllojbuxheti from T_LLOJBUXHETI  where KODLLOJBUXHETI=''Magazina'')  )

			OR (T_NJESIADMINISTRATIVE.IDNJESIADM  in (select IDLIDHESE  from  T_LIDHJEAUTORIZIM  
			JOIN T_AUTORIZIMKOKA ON T_AUTORIZIMKOKA.IDAUTORIZIMEKOKA=T_LIDHJEAUTORIZIM.IDAUTORIZIMEKOKA
			JOIN T_AUTORIZIMTRUPI ON T_AUTORIZIMTRUPI.IDAUTORIZIMKOKA=T_AUTORIZIMKOKA.IDAUTORIZIMEKOKA
			INNER JOIN T_NDERMARJE ON T_AUTORIZIMKOKA.IDNDERMARJE = T_NDERMARJE.IDNDERMARJE
			WHERE T_AUTORIZIMTRUPI.IDPERDORUESI not in (SELECT IDPERDORUES FROM T_PERDORUESI WHERE IDSTATUSDOK=1 AND PERDORUESUSERNAME=''' + @PERDORUES + ''') 
			AND  T_NDERMARJE.NDERMARJEKODI=''' + @NDERMARRJEKOD + '''
			AND T_LIDHJEAUTORIZIM.IDSTATUSDOK=1 AND IDLLOJI in (select idllojbuxheti from T_LLOJBUXHETI  where KODLLOJBUXHETI=''Magazina'') )))  '
		end
ELSE 
begin
	SET @AUTORIZIM = ''
	SET @JOAUTORIZIM =''
end
 --Eshte bere me WITH  ROW_NUMBER OVER  per te grupuar rrjeshtat qe kthehen 2 here dhe merret rreshti i pare qe kthehet
 --BEHET grupimi sipas KODIT DHE DATES SE MODIFIKIMIT DHE GJITHASHTU RENDITEN SIPAS IDSTATUSDOK
 --Eshte shtuar pjesa e WITH me select  deri te rk FROM (  --   dhe ne fund -- ) TRUPIBRENDA )
SET @SHPREHJE1='  WITH TRUPIJASHTE AS (
	SELECT IDNJESIADM ID, KODI, PERSHKRIMI, ADRESA,TELEFON, AKTIV, DTMODIFIKIM , IDLLOJMAGAZINE, IDSTATUSDOK,rk_kukureci,ROW_NUMBER() OVER(PARTITION BY TRUPIBRENDA.KODI ORDER BY DTMODIFIKIM desc) rk FROM(
	SELECT IDNJESIADM , KODI, PERSHKRIMI, ADRESA, TELEFON , AKTIV, DTMODIFIKIM , IDLLOJMAGAZINE, IDSTATUSDOK,ROW_NUMBER() OVER(PARTITION BY KUKURECI.KODI, DTMODIFIKIM  ORDER BY IDSTATUSDOK) rk_KUKURECI from(
		SELECT T_NJESIADMINISTRATIVE.IDNJESIADM, KODI, PERSHKRIMI, LEFT(ADRESA,50) AS ADRESA,T_NJESIADMINISTRATIVE.TELEFON , T_NJESIADMINISTRATIVE.AKTIV,  
		CASE WHEN T_NJESIADMINISTRATIVE.DTMODIFIKIMI IS NULL THEN T_NJESIADMINISTRATIVE.DTKRIJIMI 
		  ELSE T_NJESIADMINISTRATIVE.DTMODIFIKIMI END AS DTMODIFIKIM ,T_NJESIADMINISTRATIVE.IDLLOJMAGAZINE, T_NJESIADMINISTRATIVE.IDSTATUSDOK
		  FROM T_NJESIADMINISTRATIVE
			INNER JOIN T_NDERMARJE ON T_NDERMARJE.IDNDERMARJE = T_NJESIADMINISTRATIVE.IDNDERMARJE
			LEFT OUTER JOIN  T_LIDHJEAUTORIZIM ON T_LIDHJEAUTORIZIM.IDLIDHESE=T_NJESIADMINISTRATIVE.IDNJESIADM
			LEFT OUTER JOIN T_AUTORIZIMKOKA ON T_AUTORIZIMKOKA.IDAUTORIZIMEKOKA=T_LIDHJEAUTORIZIM.IDAUTORIZIMEKOKA
		WHERE ISNULL(CASE WHEN ISNULL(CASE WHEN T_NJESIADMINISTRATIVE.DTMODIFIKIMI IS NULL THEN T_NJESIADMINISTRATIVE.DTKRIJIMI ELSE T_NJESIADMINISTRATIVE.DTMODIFIKIMI END, ''01/01/1920'')>ISNULL			(CASE WHEN T_AUTORIZIMKOKA.DTMODIFIKIMI IS NULL THEN T_AUTORIZIMKOKA.DTKRIJIMI ELSE T_AUTORIZIMKOKA.DTMODIFIKIMI END, ''01/01/1920'') 
			THEN 
		ISNULL(CASE WHEN T_NJESIADMINISTRATIVE.DTMODIFIKIMI IS NULL THEN T_NJESIADMINISTRATIVE.DTKRIJIMI ELSE T_NJESIADMINISTRATIVE.DTMODIFIKIMI END, ''01/01/1920'')
		ELSE ISNULL(CASE WHEN T_AUTORIZIMKOKA.DTMODIFIKIMI IS NULL THEN T_AUTORIZIMKOKA.DTKRIJIMI ELSE T_AUTORIZIMKOKA.DTMODIFIKIMI END, ''01/01/1920'') END,''1/1/1900'') >  '''+  CONVERT(VARCHAR			(200), @DTFUNDITLEXUAR, 120)  + '''
		  AND (IDLLOJMAGAZINE = 1 OR IDLLOJMAGAZINE = 3) AND NDERMARJEKODI = ''' + @NDERMARRJEKOD + '''  '+@AUTORIZIM+' AND T_NDERMARJE.IDSTATUSDOK = 1 '

		     IF (CONVERT(datetime, @DTFUNDITLEXUAR) = @DATEMINIMALE)
	SET @SHPREHJE1 += ' AND T_NJESIADMINISTRATIVE.IDSTATUSDOK=1 '

  IF(@PERDORUES <> ''  AND CONVERT(datetime, @DTFUNDITLEXUAR) > @DATEMINIMALE)
	  SET @SHPREHJE2 = ' union 
		  SELECT T_NJESIADMINISTRATIVE.IDNJESIADM, KODI, PERSHKRIMI, LEFT(ADRESA,50) AS ADRESA,T_NJESIADMINISTRATIVE.TELEFON , T_NJESIADMINISTRATIVE.AKTIV,  
		  CASE WHEN T_NJESIADMINISTRATIVE.DTMODIFIKIMI IS NULL THEN T_NJESIADMINISTRATIVE.DTKRIJIMI 
		  ELSE T_NJESIADMINISTRATIVE.DTMODIFIKIMI END AS DTMODIFIKIM ,T_NJESIADMINISTRATIVE.IDLLOJMAGAZINE, 2 IDSTATUSDOK
		  FROM T_NJESIADMINISTRATIVE
			INNER JOIN T_NDERMARJE ON T_NDERMARJE.IDNDERMARJE = T_NJESIADMINISTRATIVE.IDNDERMARJE
			LEFT OUTER JOIN  T_LIDHJEAUTORIZIM ON T_LIDHJEAUTORIZIM.IDLIDHESE=T_NJESIADMINISTRATIVE.IDNJESIADM
			LEFT OUTER JOIN T_AUTORIZIMKOKA ON T_AUTORIZIMKOKA.IDAUTORIZIMEKOKA=T_LIDHJEAUTORIZIM.IDAUTORIZIMEKOKA
			WHERE ISNULL(CASE WHEN ISNULL(CASE WHEN T_NJESIADMINISTRATIVE.DTMODIFIKIMI IS NULL THEN T_NJESIADMINISTRATIVE.DTKRIJIMI ELSE T_NJESIADMINISTRATIVE.DTMODIFIKIMI END, ''01/01/1920'')>ISNULL			(CASE WHEN T_AUTORIZIMKOKA.DTMODIFIKIMI IS NULL THEN T_AUTORIZIMKOKA.DTKRIJIMI ELSE T_AUTORIZIMKOKA.DTMODIFIKIMI END, ''01/01/1920'') 
			THEN 
		ISNULL(CASE WHEN T_NJESIADMINISTRATIVE.DTMODIFIKIMI IS NULL THEN T_NJESIADMINISTRATIVE.DTKRIJIMI ELSE T_NJESIADMINISTRATIVE.DTMODIFIKIMI END, ''01/01/1920'')
		ELSE ISNULL(CASE WHEN T_AUTORIZIMKOKA.DTMODIFIKIMI IS NULL THEN T_AUTORIZIMKOKA.DTKRIJIMI ELSE T_AUTORIZIMKOKA.DTMODIFIKIMI END, ''01/01/1920'') END,''1/1/1900'') >  '''+  CONVERT(VARCHAR			(200), @DTFUNDITLEXUAR, 120)  + '''
		   AND  (IDLLOJMAGAZINE = 1 OR IDLLOJMAGAZINE = 3) AND  NDERMARJEKODI = ''' + @NDERMARRJEKOD + '''  '+@JOAUTORIZIM+' AND T_NDERMARJE.IDSTATUSDOK = 1 
 )KUKURECI
	) TRUPIBRENDA 
	) ' 

  ELSE
	  SET @SHPREHJE2=' )KUKURECI
	  ) TRUPIBRENDA 
	)'

SET @SHPREHJE3 = 'SELECT  ID, KODI, PERSHKRIMI, ADRESA,TELEFON , AKTIV, DTMODIFIKIM , IDLLOJMAGAZINE, IDSTATUSDOK FROM (SELECT ID, KODI, PERSHKRIMI, ADRESA,TELEFON , AKTIV, DTMODIFIKIM , IDLLOJMAGAZINE, IDSTATUSDOK, ROW_NUMBER() OVER (ORDER BY DTMODIFIKIM, ID) AS NR_RRESHTI  FROM (
 '
 --selektojme vetem rreshtin e pare per cdo grupim
SET @SHPREHJE4='
					select  ID, KODI, PERSHKRIMI, ADRESA,TELEFON , AKTIV, DTMODIFIKIM , IDLLOJMAGAZINE, IDSTATUSDOK FROM
					TRUPIJASHTE t
					WHERE t.rk=1 AND t.rk_kukureci=1 ' 
SET @SHPREHJE5 =' ) AS TRUPI ) AS CHUNK '
SET @SHPREHJE6 = ' WHERE  NR_RRESHTI BETWEEN (' + @NRSEL + ' * ' + @NRCHUNK + ' - ' + @NRSEL + ' + 1) AND (' + @NRSEL + ' * ' + @NRCHUNK + ') '	
SET @SHPREHJE7 = ' ORDER BY DTMODIFIKIM  '


IF (@NRSEL > 0 AND  @NRCHUNK > 0)
BEGIN
  EXEC  (@SHPREHJE1 + @SHPREHJE2  + @SHPREHJE3 + @SHPREHJE4+ @SHPREHJE5 + @SHPREHJE6 + @SHPREHJE7)
 PRINT (@SHPREHJE1)
 PRINT (@SHPREHJE2)
 PRINT (@SHPREHJE3)
 PRINT (@SHPREHJE4)
 PRINT (@SHPREHJE5)
 PRINT (@SHPREHJE6)
 PRINT (@SHPREHJE7)
END
ELSE
BEGIN 
  EXEC  (@SHPREHJE1 + @SHPREHJE2 +  @SHPREHJE3+  @SHPREHJE4 +  @SHPREHJE5  + @SHPREHJE7)
 PRINT (@SHPREHJE1)
 PRINT (@SHPREHJE2)
 PRINT (@SHPREHJE3)
 PRINT (@SHPREHJE4)
 PRINT (@SHPREHJE5)
 PRINT (@SHPREHJE7)
END 
END
GO
IF OBJECT_ID(N'dbo.prc_Integrim_lexoNenGrupPasDatesSeFundit') IS NOT NULL DROP PROCEDURE [dbo].[prc_Integrim_lexoNenGrupPasDatesSeFundit];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROCEDURE [dbo].[prc_Integrim_lexoNenGrupPasDatesSeFundit] (
	@NRSEL AS VARCHAR(MAX),
	@NRCHUNK AS VARCHAR(MAX),
	@DTFUNDITLEXUAR VARCHAR(MAX),
	@NDERMARRJEKOD T_KOD_VAR,
	@PERDORUES T_KOD_VAR
)
AS
BEGIN
DECLARE @SHPREHJE AS VARCHAR(MAX)
DECLARE @SHPREHJE2 AS VARCHAR(8000)
	DECLARE @SHPREHJE3 AS VARCHAR(8000)
	DECLARE @SHPREHJE4 AS VARCHAR(8000)

SET @SHPREHJE = '
SELECT	IDKODIFIKIMI ID, KODKODIFIKIMI, PERSHKRIMKODIFIKIMI, PRINDI, IMAZH, DTMODIFIKIM, IDSTATUSDOK 
FROM	(	SELECT	IDKODIFIKIMI, KODKODIFIKIMI, PERSHKRIMKODIFIKIMI, PRINDI, IMAZH, DTMODIFIKIM, IDSTATUSDOK, ROW_NUMBER() OVER (ORDER BY DTMODIFIKIM, IDKODIFIKIMI) AS NR_RRESHTI 
			FROM	(	SELECT	T_KODIFIKIMARTIKULLI.IDKODIFIKIMI, T_KODIFIKIMARTIKULLI.KODKODIFIKIMI, T_KODIFIKIMARTIKULLI.PERSHKRIMKODIFIKIMI, PRINDI.KODKODIFIKIMI AS PRINDI,
								(SELECT ''\'' + MAX(T_ARKIVA.PATH) AS IMAZHI FROM T_ARKIVA WHERE T_ARKIVA.IDDOK = T_KODIFIKIMARTIKULLI.IDKODIFIKIMI AND T_ARKIVA.IDSTATUSDOK<>2) AS IMAZH,
								CASE WHEN T_KODIFIKIMARTIKULLI.DTMODIFIKIMI IS NULL THEN T_KODIFIKIMARTIKULLI.DTKRIJIMI ELSE T_KODIFIKIMARTIKULLI.DTMODIFIKIMI END AS DTMODIFIKIM, 
								T_KODIFIKIMARTIKULLI.IDSTATUSDOK
						FROM	T_KODIFIKIMARTIKULLI 
'
SET @SHPREHJE2 = '				INNER JOIN T_NDERMARJE ON T_NDERMARJE.IDNDERMARJE =  T_KODIFIKIMARTIKULLI.IDNDERMARJE
								INNER JOIN T_KODIFIKIMARTIKULLI AS PRINDI ON PRINDI.IDKODIFIKIMI = T_KODIFIKIMARTIKULLI.IDPRINDI
						WHERE	T_KODIFIKIMARTIKULLI.NIVELKODIFIKIMI = 2 
								AND ISNULL(CASE WHEN T_KODIFIKIMARTIKULLI.DTMODIFIKIMI IS NULL THEN T_KODIFIKIMARTIKULLI.DTKRIJIMI 
								ELSE T_KODIFIKIMARTIKULLI.DTMODIFIKIMI END, ''01/01/1920'') > ''' +  @DTFUNDITLEXUAR  + '''
								AND NDERMARJEKODI = ''' + @NDERMARRJEKOD + ''' AND T_NDERMARJE.IDSTATUSDOK = 1
					 ) AS TRUPI
		) AS CHUNK
'
SET @SHPREHJE3 = ' 
WHERE  NR_RRESHTI BETWEEN (' + @NRSEL + ' * ' + @NRCHUNK + ' - ' + @NRSEL + ' + 1) AND (' + @NRSEL + ' * ' + @NRCHUNK + ') 
'	
SET @SHPREHJE4 = ' 
ORDER BY DTMODIFIKIM 
' 

IF (@NRSEL > 0 AND  @NRCHUNK > 0)
BEGIN
  EXEC (@SHPREHJE + @SHPREHJE2 + @SHPREHJE3 + @SHPREHJE4)
  PRINT (@SHPREHJE + @SHPREHJE2 + @SHPREHJE3 + @SHPREHJE4)
END
ELSE
BEGIN 
  EXEC (@SHPREHJE + @SHPREHJE2 + @SHPREHJE4)
  PRINT (@SHPREHJE + @SHPREHJE2 +  @SHPREHJE4)
END 
END
GO
IF OBJECT_ID(N'dbo.prc_Integrim_lexoNivelCmimiPasDatesSeFundit') IS NOT NULL DROP PROCEDURE [dbo].[prc_Integrim_lexoNivelCmimiPasDatesSeFundit];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROCEDURE [dbo].[prc_Integrim_lexoNivelCmimiPasDatesSeFundit]
(
	@NRSEL AS VARCHAR(MAX),
	@NRCHUNK AS VARCHAR(MAX),
	@DTFUNDITLEXUAR VARCHAR(MAX),
	@NDERMARRJEKOD T_KOD_VAR,
	@PERDORUES T_KOD_VAR
)
AS
BEGIN

DECLARE @SHPREHJE AS VARCHAR(8000)
DECLARE @SHPREHJE2 AS VARCHAR(8000)
	DECLARE @SHPREHJE3 AS VARCHAR(8000)
	DECLARE @SHPREHJE4 AS VARCHAR(8000)

SET @SHPREHJE = '
SELECT	IDNIVELCMIMI ID, KODNIVELCMIMI, PERSHKRIMNIVELCMIMI, LLOJINIVELCMIMI, MONEDHAKOD, METVSHNIVELCMIMI, NIVELCMIMIBAZE ,DTMODIFIKIM, IDSTATUSDOK
FROM	(	SELECT	IDNIVELCMIMI, KODNIVELCMIMI, PERSHKRIMNIVELCMIMI, LLOJINIVELCMIMI, MONEDHAKOD, METVSHNIVELCMIMI, NIVELCMIMIBAZE ,DTMODIFIKIM, IDSTATUSDOK, 
					ROW_NUMBER() OVER (ORDER BY DTMODIFIKIM, IDNIVELCMIMI) AS NR_RRESHTI
			FROM	(	SELECT	IDNIVELCMIMI, KODNIVELCMIMI, PERSHKRIMNIVELCMIMI, LLOJINIVELCMIMI, MONEDHAKOD, METVSHNIVELCMIMI, NIVELCMIMIBAZE ,DTMODIFIKIM, IDSTATUSDOK
						FROM	(	SELECT	T_NIVELCMIMI.IDNIVELCMIMI, T_NIVELCMIMI.KODNIVELCMIMI, PERSHKRIMNIVELCMIMI, LLOJINIVELCMIMI, MONEDHAKOD, 
											CASE WHEN T_NIVELCMIMI.BRUTONETONIVELCMIMI=0 THEN ''false'' ELSE ''true'' END AS METVSHNIVELCMIMI ,
											CASE WHEN T_NIVELCMIMI.NIVELCMIMIBAZE=0 THEN ''false'' ELSE ''true'' END AS NIVELCMIMIBAZE ,
											ISNULL(CASE WHEN T_NIVELCMIMI.DTMODIFIKIMI IS NULL THEN T_NIVELCMIMI.DTKRIJIMI 
												ELSE T_NIVELCMIMI.DTMODIFIKIMI END, ''01/01/1920'') as DTMODIFIKIM, T_NIVELCMIMI.IDSTATUSDOK
									FROM	T_NIVELCMIMI
											LEFT OUTER JOIN T_MONEDHA ON T_MONEDHA.IDMONEDHA = T_NIVELCMIMI.IDMONEDHA
											INNER JOIN T_NDERMARJE ON T_NDERMARJE.IDNDERMARJE =  T_NIVELCMIMI.IDNDERMARJE 
'
SET @SHPREHJE2 = '					WHERE	ISNULL(CASE WHEN T_NIVELCMIMI.DTMODIFIKIMI IS NULL THEN T_NIVELCMIMI.DTKRIJIMI 
												ELSE T_NIVELCMIMI.DTMODIFIKIMI END, ''01/01/1920'') > ''' +  @DTFUNDITLEXUAR  + ''' 
											and NDERMARJEKODI = ''' + @NDERMARRJEKOD + ''' AND  LLOJINIVELCMIMI=0 AND T_NDERMARJE.IDSTATUSDOK = 1
									) AS NIVELCMIMI
					 ) AS TRUPI
		 ) AS CHUNK 
'
SET @SHPREHJE3 = ' 
WHERE  NR_RRESHTI BETWEEN (' + @NRSEL + ' * ' + @NRCHUNK + ' - ' + @NRSEL + ' + 1) AND (' + @NRSEL + ' * ' + @NRCHUNK + ') 
'	
SET @SHPREHJE4 = ' 
ORDER BY DTMODIFIKIM 
' 

IF (@NRSEL > 0 AND  @NRCHUNK > 0)
BEGIN
  EXEC (@SHPREHJE + @SHPREHJE2 + @SHPREHJE3 + @SHPREHJE4)
  PRINT (@SHPREHJE + @SHPREHJE2 + @SHPREHJE3 + @SHPREHJE4)
END
ELSE
BEGIN 
  EXEC (@SHPREHJE + @SHPREHJE2 + @SHPREHJE4)
  PRINT (@SHPREHJE + @SHPREHJE2 +  @SHPREHJE4)
END 
END
GO
IF OBJECT_ID(N'dbo.prc_Integrim_lexoNiveleRegjistrimiPasDatesSeFundit') IS NOT NULL DROP PROCEDURE [dbo].[prc_Integrim_lexoNiveleRegjistrimiPasDatesSeFundit];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROCEDURE [dbo].[prc_Integrim_lexoNiveleRegjistrimiPasDatesSeFundit] (
	@NRSEL AS VARCHAR(MAX),
	@NRCHUNK AS VARCHAR(MAX),
	@DTFUNDITLEXUAR VARCHAR(MAX),
	@NDERMARRJEKOD T_KOD_VAR,
	@PERDORUES T_KOD_VAR
)
AS
BEGIN
DECLARE @SHPREHJE AS VARCHAR(MAX)
DECLARE @SHPREHJE2 AS VARCHAR(8000)
	DECLARE @SHPREHJE3 AS VARCHAR(8000)
	DECLARE @SHPREHJE4 AS VARCHAR(8000)

SET @SHPREHJE = 'SELECT IDNIVEL ID, KODI, PERSHKRIMI, IDKATDOK, DTMODIFIKIM, IDSTATUSDOK FROM (SELECT IDNIVEL, KODI, PERSHKRIMI, IDKATDOK, DTMODIFIKIM, IDSTATUSDOK, ROW_NUMBER() OVER (ORDER BY DTMODIFIKIM, IDNIVEL) AS NR_RRESHTI  FROM (SELECT IDNIVEL, KODI, PERSHKRIMI, IDKATDOK,CASE WHEN T_NIVELREGJISTRIMI.DTMODIFIKIMI IS NULL THEN T_NIVELREGJISTRIMI.DTKRIJIMI ELSE T_NIVELREGJISTRIMI.DTMODIFIKIMI END AS DTMODIFIKIM, T_NIVELREGJISTRIMI.IDSTATUSDOK
FROM T_NIVELREGJISTRIMI
	INNER JOIN T_NDERMARJE ON T_NDERMARJE.IDNDERMARJE =  T_NIVELREGJISTRIMI.IDNDERMARRJE '
SET @SHPREHJE2 = ' WHERE ISNULL(CASE WHEN T_NIVELREGJISTRIMI.DTMODIFIKIMI IS NULL THEN T_NIVELREGJISTRIMI.DTKRIJIMI ELSE T_NIVELREGJISTRIMI.DTMODIFIKIMI END, ''01/01/1920'') > ''' +  @DTFUNDITLEXUAR  + '''
	AND NDERMARJEKODI = ''' + @NDERMARRJEKOD + ''' AND T_NDERMARJE.IDSTATUSDOK = 1 AND IDKATDOK IN (1, 2, 6)) AS TRUPI) AS CHUNK '
SET @SHPREHJE3 = ' WHERE  NR_RRESHTI BETWEEN (' + @NRSEL + ' * ' + @NRCHUNK + ' - ' + @NRSEL + ' + 1) AND (' + @NRSEL + ' * ' + @NRCHUNK + ') '	
SET @SHPREHJE4 = ' ORDER BY DTMODIFIKIM ' 

IF (@NRSEL > 0 AND  @NRCHUNK > 0)
BEGIN
  EXEC (@SHPREHJE + @SHPREHJE2 + @SHPREHJE3 + @SHPREHJE4)
  PRINT (@SHPREHJE + @SHPREHJE2 + @SHPREHJE3 + @SHPREHJE4)
END
ELSE
BEGIN 
  EXEC (@SHPREHJE + @SHPREHJE2 + @SHPREHJE4)
  PRINT (@SHPREHJE + @SHPREHJE2 +  @SHPREHJE4)
END 
END
GO
IF OBJECT_ID(N'dbo.prc_Integrim_lexoNivleTVSHPasDatesSeFundit') IS NOT NULL DROP PROCEDURE [dbo].[prc_Integrim_lexoNivleTVSHPasDatesSeFundit];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROCEDURE [dbo].[prc_Integrim_lexoNivleTVSHPasDatesSeFundit] (
	@NRSEL AS VARCHAR(MAX),
	@NRCHUNK AS VARCHAR(MAX),
	@DTFUNDITLEXUAR VARCHAR(MAX),
	@NDERMARRJEKOD T_KOD_VAR,
	@PERDORUES T_KOD_VAR
)
AS
BEGIN
DECLARE @SHPREHJE AS VARCHAR(MAX)
DECLARE @SHPREHJE2 AS VARCHAR(8000)
	DECLARE @SHPREHJE3 AS VARCHAR(8000)
	DECLARE @SHPREHJE4 AS VARCHAR(8000)

SET @SHPREHJE = '
SELECT	IDTAKSA ID, KODI, PERSHKRIMI, NORMAPERQINDJE, DTMODIFIKIM, IDSTATUSDOK 
FROM	(SELECT	IDTAKSA, KODI, PERSHKRIMI, NORMAPERQINDJE, DTMODIFIKIM, IDSTATUSDOK, ROW_NUMBER() OVER (ORDER BY DTMODIFIKIM, IDTAKSA) AS NR_RRESHTI 
		 FROM	(SELECT	 T_TAKSAT.IDTAKSA, KODI, PERSHKRIMI, NORMAPERQINDJE, CASE WHEN T_TAKSAT.DTMODIFIKIMI IS NULL THEN T_TAKSAT.DTKRIJIMI ELSE T_TAKSAT.DTMODIFIKIMI END AS DTMODIFIKIM, T_TAKSAT.IDSTATUSDOK
				 FROM	 T_TAKSAT 
'
 SET @SHPREHJE2 = '		 INNER JOIN T_NDERMARJE ON T_NDERMARJE.IDNDERMARJE = T_TAKSAT.IDNDERM
				 WHERE	 T_TAKSAT.IDLLOJTAKSE = 1 AND ISNULL(CASE WHEN T_TAKSAT.DTMODIFIKIMI IS NULL THEN T_TAKSAT.DTKRIJIMI 
							ELSE T_TAKSAT.DTMODIFIKIMI END, ''01/01/1920'') > ''' +   @DTFUNDITLEXUAR  + ''' 
						 AND NDERMARJEKODI = ''' + @NDERMARRJEKOD + ''' AND T_NDERMARJE.IDSTATUSDOK = 1
				 ) AS TRUPI  
		 ) AS CHUNK 
'
SET @SHPREHJE3 = ' 
WHERE  NR_RRESHTI BETWEEN (' + @NRSEL + ' * ' + @NRCHUNK + ' - ' + @NRSEL + ' + 1) AND (' + @NRSEL + ' * ' + @NRCHUNK + ') 
'	
SET @SHPREHJE4 = ' 
ORDER BY DTMODIFIKIM 
' 

IF (@NRSEL > 0 AND  @NRCHUNK > 0)
BEGIN
  EXEC (@SHPREHJE + @SHPREHJE2 + @SHPREHJE3 + @SHPREHJE4)
  PRINT (@SHPREHJE + @SHPREHJE2 + @SHPREHJE3 + @SHPREHJE4)
END
ELSE
BEGIN 
  EXEC (@SHPREHJE + @SHPREHJE2 + @SHPREHJE4)
  PRINT (@SHPREHJE + @SHPREHJE2 +  @SHPREHJE4)
END 
END
GO
IF OBJECT_ID(N'dbo.prc_Integrim_lexoNjesiBazePasDatesSeFundit') IS NOT NULL DROP PROCEDURE [dbo].[prc_Integrim_lexoNjesiBazePasDatesSeFundit];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROCEDURE [dbo].[prc_Integrim_lexoNjesiBazePasDatesSeFundit] (
	@NRSEL AS VARCHAR(MAX),
	@NRCHUNK AS VARCHAR(MAX),
	@DTFUNDITLEXUAR VARCHAR(MAX),
	@NDERMARRJEKOD T_KOD_VAR,
	@PERDORUES T_KOD_VAR
)
AS
BEGIN
DECLARE @SHPREHJE AS VARCHAR(MAX)
DECLARE @SHPREHJE2 AS VARCHAR(8000)
	DECLARE @SHPREHJE3 AS VARCHAR(8000)
	DECLARE @SHPREHJE4 AS VARCHAR(8000)

SET @SHPREHJE = 'SELECT KODNJESIA, DTMODIFIKIM, IDSTATUSDOK FROM (SELECT KODNJESIA, DTMODIFIKIM, IDSTATUSDOK, ROW_NUMBER() OVER (ORDER BY DTMODIFIKIM, IDNJESIA) AS NR_RRESHTI FROM (SELECT T_NJESIARTIKULLI.IDNJESIA, KODNJESIA,CASE WHEN T_NJESIARTIKULLI.DTMODIFIKIMI IS NULL THEN T_NJESIARTIKULLI.DTKRIJIMI ELSE T_NJESIARTIKULLI.DTMODIFIKIMI END AS DTMODIFIKIM, T_NJESIARTIKULLI.IDSTATUSDOK
  FROM T_NJESIARTIKULLI
  INNER JOIN T_NDERMARJE ON T_NDERMARJE.IDNDERMARJE = T_NJESIARTIKULLI.IDNDERMARJE '
 SET @SHPREHJE2 = ' WHERE ISNULL(CASE WHEN T_NJESIARTIKULLI.DTMODIFIKIMI IS NULL THEN T_NJESIARTIKULLI.DTKRIJIMI ELSE T_NJESIARTIKULLI.DTMODIFIKIMI END, ''01/01/1920'') > ''' +   @DTFUNDITLEXUAR + ''' AND NDERMARJEKODI = ''' + @NDERMARRJEKOD + ''' 
  AND T_NDERMARJE.IDSTATUSDOK = 1) AS TRUPI ) AS CHUNK '
SET @SHPREHJE3 = ' WHERE  NR_RRESHTI BETWEEN (' + @NRSEL + ' * ' + @NRCHUNK + ' - ' + @NRSEL + ' + 1) AND (' + @NRSEL + ' * ' + @NRCHUNK + ') '	
SET @SHPREHJE4 = ' ORDER BY DTMODIFIKIM ' 

IF (@NRSEL > 0 AND  @NRCHUNK > 0)
BEGIN
  EXEC (@SHPREHJE + @SHPREHJE2 + @SHPREHJE3 + @SHPREHJE4)
  PRINT (@SHPREHJE + @SHPREHJE2 + @SHPREHJE3 + @SHPREHJE4)
END
ELSE
BEGIN 
  EXEC (@SHPREHJE + @SHPREHJE2 + @SHPREHJE4)
  PRINT (@SHPREHJE + @SHPREHJE2 +  @SHPREHJE4)
END 
END
GO
IF OBJECT_ID(N'dbo.prc_Integrim_lexoQytetePasDatesSeFundit') IS NOT NULL DROP PROCEDURE [dbo].[prc_Integrim_lexoQytetePasDatesSeFundit];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROCEDURE [dbo].[prc_Integrim_lexoQytetePasDatesSeFundit] (
	@NRSEL AS VARCHAR(MAX),
	@NRCHUNK AS VARCHAR(MAX),
	@DTFUNDITLEXUAR VARCHAR(MAX),
	@NDERMARRJEKOD T_KOD_VAR,
	@PERDORUES T_KOD_VAR
)
AS
BEGIN
DECLARE @SHPREHJE AS VARCHAR(MAX)
DECLARE @SHPREHJE2 AS VARCHAR(8000)
	DECLARE @SHPREHJE3 AS VARCHAR(8000)
	DECLARE @SHPREHJE4 AS VARCHAR(8000)

SET @SHPREHJE = '
SELECT	IDQYTETI ID, QYTETIKODI, QYTETIEMRI, DTMODIFIKIM, IDSTATUSDOK 
FROM	(	SELECT	IDQYTETI, QYTETIKODI, QYTETIEMRI, DTMODIFIKIM, IDSTATUSDOK, ROW_NUMBER() OVER (ORDER BY DTMODIFIKIM, IDQYTETI) AS NR_RRESHTI 
			FROM	(	SELECT	IDQYTETI, QYTETIKODI, QYTETIEMRI,CASE WHEN T_QYTETI.DTMODIFIKIMI IS NULL THEN T_QYTETI.DTKRIJIMI ELSE T_QYTETI.DTMODIFIKIMI END AS DTMODIFIKIM, T_QYTETI.IDSTATUSDOK
						FROM	T_QYTETI 
'
SET @SHPREHJE2 = '				INNER JOIN T_NDERMARJE ON T_NDERMARJE.IDNDERMARJE =  T_QYTETI.IDNDERMARJE
						WHERE	ISNULL(CASE WHEN T_QYTETI.DTMODIFIKIMI IS NULL THEN T_QYTETI.DTKRIJIMI ELSE T_QYTETI.DTMODIFIKIMI END, ''01/01/1920'') > ''' +  @DTFUNDITLEXUAR  + '''
								AND NDERMARJEKODI = ''' + @NDERMARRJEKOD + ''' AND T_NDERMARJE.IDSTATUSDOK = 1
					 ) AS TRUPI 
		 ) AS CHUNK 
'
SET @SHPREHJE3 = ' 
WHERE  NR_RRESHTI BETWEEN (' + @NRSEL + ' * ' + @NRCHUNK + ' - ' + @NRSEL + ' + 1) AND (' + @NRSEL + ' * ' + @NRCHUNK + ') 
'	
SET @SHPREHJE4 = ' 
ORDER BY DTMODIFIKIM 
' 

IF (@NRSEL > 0 AND  @NRCHUNK > 0)
BEGIN
  EXEC (@SHPREHJE + @SHPREHJE2 + @SHPREHJE3 + @SHPREHJE4)
  PRINT (@SHPREHJE + @SHPREHJE2 + @SHPREHJE3 + @SHPREHJE4)
END
ELSE
BEGIN 
  EXEC (@SHPREHJE + @SHPREHJE2 + @SHPREHJE4)
  PRINT (@SHPREHJE + @SHPREHJE2 +  @SHPREHJE4)
END 
END
GO
IF OBJECT_ID(N'dbo.prc_Integrim_lexoTransportuesPasDatesSeFundit') IS NOT NULL DROP PROCEDURE [dbo].[prc_Integrim_lexoTransportuesPasDatesSeFundit];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROCEDURE [dbo].[prc_Integrim_lexoTransportuesPasDatesSeFundit] (
	@NRSEL AS VARCHAR(MAX),
	@NRCHUNK AS VARCHAR(MAX),
	@DTFUNDITLEXUAR VARCHAR(MAX),
	@NDERMARRJEKOD T_KOD_VAR,
	@PERDORUES T_KOD_VAR
)
AS
BEGIN

	DECLARE @SHPREHJE AS VARCHAR(8000)
	DECLARE @SHPREHJE2 AS VARCHAR(8000)
	DECLARE @SHPREHJE3 AS VARCHAR(8000)
	DECLARE @SHPREHJE4 AS VARCHAR(8000)	

SET @SHPREHJE = ' SELECT IDTRANSPORTUES ID, EMERTIMI, NIPT, ADRESA, TEL, IDSTATUSDOK, TARGA, DTMODIFIKIM
FROM (SELECT IDTRANSPORTUES, EMERTIMI, NIPT, ADRESA, TEL, IDSTATUSDOK, TARGA, DTMODIFIKIM, ROW_NUMBER() OVER (ORDER BY DTMODIFIKIM, IDTRANSPORTUES) AS NR_RRESHTI 
	  FROM (SELECT IDTRANSPORTUES, EMERTIMI, NIPT, ADRESA, TEL, T_TRANSPORTUES.IDSTATUSDOK, TARGA, 
				CASE WHEN T_TRANSPORTUES.DTMODIFIKIMI IS NULL THEN T_TRANSPORTUES.DTKRIJIMI ELSE T_TRANSPORTUES.DTMODIFIKIMI END AS DTMODIFIKIM
			FROM T_TRANSPORTUES 
				INNER JOIN T_NDERMARJE ON T_TRANSPORTUES.IDNDERMARRJE = T_NDERMARJE.IDNDERMARJE '
	
SET @SHPREHJE2 = ' WHERE ISNULL(CASE WHEN T_TRANSPORTUES.DTMODIFIKIMI IS NULL THEN T_TRANSPORTUES.DTKRIJIMI ELSE T_TRANSPORTUES.DTMODIFIKIMI END, ''01/01/1920'') > ''' +  @DTFUNDITLEXUAR + ''' 
  AND NDERMARJEKODI = ''' + @NDERMARRJEKOD + ''' AND  T_NDERMARJE.IDSTATUSDOK = 1) AS TRUPI) AS CHUNK '
SET @SHPREHJE3 = ' WHERE NR_RRESHTI BETWEEN (' + @NRSEL + ' * ' + @NRCHUNK + ' - ' + @NRSEL + ' + 1) AND (' + @NRSEL + ' * ' + @NRCHUNK + ') '	
SET @SHPREHJE4 = ' ORDER BY DTMODIFIKIM ' 

IF (@NRSEL > 0 AND  @NRCHUNK > 0)
BEGIN
  EXEC (@SHPREHJE + @SHPREHJE2 + @SHPREHJE3 + @SHPREHJE4)
  PRINT (@SHPREHJE + @SHPREHJE2 + @SHPREHJE3 + @SHPREHJE4)
END
ELSE
BEGIN 
  EXEC (@SHPREHJE + @SHPREHJE2 + @SHPREHJE4)
  PRINT (@SHPREHJE + @SHPREHJE2 +  @SHPREHJE4)
END 
END
GO
IF OBJECT_ID(N'dbo.prc_Integrim_lexoZbritjeAnalitikePasDatesSeFundit') IS NOT NULL DROP PROCEDURE [dbo].[prc_Integrim_lexoZbritjeAnalitikePasDatesSeFundit];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROCEDURE [dbo].[prc_Integrim_lexoZbritjeAnalitikePasDatesSeFundit] (
	@NRSEL AS VARCHAR(MAX),
	@NRCHUNK AS VARCHAR(MAX),
	@DTFUNDITLEXUAR VARCHAR(MAX),
	@NDERMARRJEKOD T_KOD_VAR,
	@PERDORUES T_KOD_VAR
)
AS
BEGIN

DECLARE @SHPREHJE AS VARCHAR(8000)
DECLARE @SHPREHJE2 AS VARCHAR(8000)
DECLARE @SHPREHJE3 AS VARCHAR(8000)
DECLARE @SHPREHJE4 AS VARCHAR(8000)
DECLARE @AUTORIZIM AS VARCHAR(8000)

IF(@PERDORUES <> '')	
BEGIN
SET @AUTORIZIM = 'AND ( T_ZBRITJEANALITIKE.IDARTIKULLI  IN (	SELECT	IDLIDHESE  
															FROM	T_LIDHJEAUTORIZIM  
															WHERE	T_LIDHJEAUTORIZIM.IDSTATUSDOK=1 
																	AND IDAUTORIZIMEKOKA IN (	SELECT	IDAUTORIZIMKOKA  
																								FROM	T_AUTORIZIMTRUPI  
																								WHERE	IDPERDORUESI = (	SELECT IDPERDORUES FROM T_PERDORUESI WHERE IDSTATUSDOK=1 AND PERDORUESUSERNAME=''' + @PERDORUES + ''')
																								) 
																	AND IDLLOJI IN ( SELECT	idllojbuxheti  FROM	T_LLOJBUXHETI  WHERE	KODLLOJBUXHETI=''Artikulli'') 
																	AND T_LIDHJEAUTORIZIM.DTKRIJIMI> '''+  CONVERT(VARCHAR(200), @DTFUNDITLEXUAR, 120)  + '''
																	  )
										OR T_ZBRITJEANALITIKE.IDARTIKULLI  NOT IN (	SELECT	idlidhese FROM	T_LIDHJEAUTORIZIM 
																				WHERE	IDLLOJI in (select idllojbuxheti FROM T_LLOJBUXHETI  WHERE KODLLOJBUXHETI=''Artikulli'') AND T_LIDHJEAUTORIZIM.IDSTATUSDOK=1
																			)
										) '
END
ELSE
SET @AUTORIZIM = ''

SET @SHPREHJE = '
SELECT	[IDZBRITJEANALITIKE] AS ID, [IDARTIKULLI], [IDNIVELZBRITJE], [LLOJZBRITJE], [ZBRITJA] as [ZBRITJA1] , [IDSTATUSDOK], [DTMODIFIKIM], NJESIA1, NJESIA2, [ZBRITJA2], [KODARTIKULLI], KODNIVELZBRITJE
FROM	(	SELECT	[IDZBRITJEANALITIKE], [IDARTIKULLI], [IDNIVELZBRITJE], [LLOJZBRITJE], [ZBRITJA], [IDSTATUSDOK], [DTMODIFIKIM], NJESIA1, NJESIA2, [ZBRITJA2],[KODARTIKULLI], KODNIVELZBRITJE,
					ROW_NUMBER() OVER (ORDER BY DTMODIFIKIM, IDZBRITJEANALITIKE) AS NR_RRESHTI
			FROM	(	SELECT  [IDZBRITJEANALITIKE], T_ZBRITJEANALITIKE.[IDARTIKULLI], T_ZBRITJEANALITIKE.[IDNIVELZBRITJE], [LLOJZBRITJE], [ZBRITJA], T_ZBRITJEANALITIKE.[IDSTATUSDOK], 
								ISNULL ( CASE WHEN T_ZBRITJEANALITIKE.DTMODIFIKIMI IS NULL THEN T_ZBRITJEANALITIKE.DTKRIJIMI ELSE T_ZBRITJEANALITIKE.DTMODIFIKIMI END, ''01/01/1919'' ) as DTMODIFIKIM, T_NJESIARTIKULLI1.KODNJESIA NJESIA1, T_NJESIARTIKULLI2.KODNJESIA NJESIA2, [ZBRITJA2], [KODARTIKULLI], KODNIVELZBRITJE
						FROM	T_ZBRITJEANALITIKE
								INNER JOIN T_NDERMARJE ON T_NDERMARJE.IDNDERMARJE =  T_ZBRITJEANALITIKE.IDNDERMARJE
								INNER JOIN T_NJESIARTIKULLI T_NJESIARTIKULLI1 ON T_ZBRITJEANALITIKE.[IDNJESIA] = T_NJESIARTIKULLI1.IDNJESIA
								INNER JOIN T_NJESIARTIKULLI T_NJESIARTIKULLI2 ON T_ZBRITJEANALITIKE.[IDNJESIA2] = T_NJESIARTIKULLI2.IDNJESIA
								INNER JOIN T_ARTIKULLI ON T_ZBRITJEANALITIKE.[IDARTIKULLI] = T_ARTIKULLI.IDARTIKULLI
								INNER JOIN T_NIVELZBRITJE ON T_NIVELZBRITJE.[IDNIVELZBRITJE] = T_ZBRITJEANALITIKE.IDNIVELZBRITJE
						WHERE	ISNULL (CASE WHEN T_ZBRITJEANALITIKE.DTMODIFIKIMI IS NULL THEN T_ZBRITJEANALITIKE.DTKRIJIMI ELSE T_ZBRITJEANALITIKE.DTMODIFIKIMI END, ''01/01/1920'') >  ''' +  @DTFUNDITLEXUAR  + ''' 
								AND NDERMARJEKODI = ''' + @NDERMARRJEKOD + ''' AND T_NDERMARJE.IDSTATUSDOK = 1  AND T_ARTIKULLI.IDSTATUSDOK=1 AND T_NIVELZBRITJE.IDSTATUSDOK=1
								'+ @AUTORIZIM +'	
						) AS TRUPI 
			) AS CHUNK '
SET @SHPREHJE2 = ' WHERE  NR_RRESHTI BETWEEN (' + @NRSEL + ' * ' + @NRCHUNK + ' - ' + @NRSEL + ' + 1) AND (' + @NRSEL + ' * ' + @NRCHUNK + ') '	
SET @SHPREHJE3 = 'ORDER BY DTMODIFIKIM'

IF (@NRSEL > 0 AND  @NRCHUNK > 0)
BEGIN
  EXEC (@SHPREHJE + @SHPREHJE2 + @SHPREHJE3 )
  PRINT (@SHPREHJE + @SHPREHJE2 + @SHPREHJE3 )
END
ELSE
BEGIN 
  EXEC (@SHPREHJE + @SHPREHJE3)
  PRINT (@SHPREHJE + @SHPREHJE3)
END 
END
GO
IF OBJECT_ID(N'dbo.prc_Integrim_lexoZbritjeArtikullPasDatesSeFundit') IS NOT NULL DROP PROCEDURE [dbo].[prc_Integrim_lexoZbritjeArtikullPasDatesSeFundit];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROCEDURE [dbo].[prc_Integrim_lexoZbritjeArtikullPasDatesSeFundit] (
	@NRSEL AS VARCHAR(MAX),
	@NRCHUNK AS VARCHAR(MAX),
	@DTFUNDITLEXUAR VARCHAR(MAX),
	@NDERMARRJEKOD T_KOD_VAR,
	@PERDORUES T_KOD_VAR
)
AS
BEGIN
  
  DECLARE @SHPREHJE AS VARCHAR(MAX)
  DECLARE @SHPREHJE2 AS VARCHAR(8000)
  	DECLARE @SHPREHJE3 AS VARCHAR(8000)
	DECLARE @SHPREHJE4 AS VARCHAR(8000)
SET @SHPREHJE = 'SELECT KODARTIKULLI, KODNIVELZBRITJE, KODNJESIA, DTFILLIMIT, ZBRITJA, DTMODIFIKIM, IDSTATUSDOK FROM (SELECT KODARTIKULLI, KODNIVELZBRITJE, KODNJESIA, DTFILLIMIT, ZBRITJA, DTMODIFIKIM, IDSTATUSDOK, ROW_NUMBER() OVER (ORDER BY DTMODIFIKIM, IDNIVELZBRITJE) AS NR_RRESHTI  FROM (SELECT T_ZBRITJEANALITIKE.IDNIVELZBRITJE, KODARTIKULLI, KODNIVELZBRITJE, NJESI1.KODNJESIA, CONVERT(DATE, DTFILLIMIT) AS DTFILLIMIT, ZBRITJA
  ,CASE WHEN T_ZBRITJEANALITIKE.DTMODIFIKIMI IS NULL THEN T_ZBRITJEANALITIKE.DTKRIJIMI ELSE T_ZBRITJEANALITIKE.DTMODIFIKIMI END AS DTMODIFIKIM, T_ZBRITJEANALITIKE.IDSTATUSDOK FROM T_ZBRITJEANALITIKE
  INNER JOIN T_NDERMARJE ON T_NDERMARJE.IDNDERMARJE =  T_ZBRITJEANALITIKE.IDNDERMARJE '
SET @SHPREHJE2 = '  INNER JOIN T_ARTIKULLI ON T_ARTIKULLI.IDARTIKULLI = T_ZBRITJEANALITIKE.IDARTIKULLI
  INNER JOIN T_NIVELZBRITJE ON T_NIVELZBRITJE.IDNIVELZBRITJE = T_ZBRITJEANALITIKE.IDNIVELZBRITJE
  INNER JOIN T_NJESIARTIKULLI AS NJESI1 ON NJESI1.IDNJESIA = T_ZBRITJEANALITIKE.IDNJESIA
  WHERE ISNULL(CASE WHEN T_ZBRITJEANALITIKE.DTMODIFIKIMI IS NULL THEN T_ZBRITJEANALITIKE.DTKRIJIMI ELSE T_ZBRITJEANALITIKE.DTMODIFIKIMI END, ''01/01/1920'') > ''' + @DTFUNDITLEXUAR + ''' 
  AND NDERMARJEKODI = ''' + @NDERMARRJEKOD + ''' AND T_NDERMARJE.IDSTATUSDOK = 1) AS TRUPI ) AS CHUNK '
SET @SHPREHJE3 = ' WHERE  NR_RRESHTI BETWEEN (' + @NRSEL + ' * ' + @NRCHUNK + ' - ' + @NRSEL + ' + 1) AND (' + @NRSEL + ' * ' + @NRCHUNK + ') '	
SET @SHPREHJE4 = ' ORDER BY DTMODIFIKIM ' 

IF (@NRSEL > 0 AND  @NRCHUNK > 0)
BEGIN
  EXEC (@SHPREHJE + @SHPREHJE2 + @SHPREHJE3 + @SHPREHJE4)
  PRINT (@SHPREHJE + @SHPREHJE2 + @SHPREHJE3 + @SHPREHJE4)
END
ELSE
BEGIN 
  EXEC (@SHPREHJE + @SHPREHJE2 + @SHPREHJE4)
  PRINT (@SHPREHJE + @SHPREHJE2 +  @SHPREHJE4)
END 
END
GO
IF OBJECT_ID(N'dbo.prc_Integrim_merrNrAutomatikPasDatesFundit') IS NOT NULL DROP PROCEDURE [dbo].[prc_Integrim_merrNrAutomatikPasDatesFundit];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROCEDURE [dbo].[prc_Integrim_merrNrAutomatikPasDatesFundit]
(
	@DTFUNDITLEXUAR VARCHAR(MAX),
	@NDERMARRJEKOD T_KOD_VAR,
	@PERDORUES T_KOD_VAR,
	@UUID VARCHAR(MAX),
	@IDNRAUTO VARCHAR(MAX),
	@IDNRAUTOIN BIT
) 

AS
BEGIN

	
	DECLARE @SHPREHJE1 VARCHAR(MAX)
	DECLARE @SHPREHJE2 VARCHAR(MAX)
	DECLARE @SHPREHJE3 VARCHAR(MAX)
	DECLARE @SHPREHJE4 VARCHAR(MAX)
	DECLARE @AUTORIZIM AS VARCHAR(8000)
	

IF(@PERDORUES <> '')	
begin
-- deklarojme kushtet e autorizimeve
	SET @AUTORIZIM = ' 
			AND (T_KONFIGAMBJENTE.IDKONFIGAMBJENTE in (select IDLIDHESE  from  T_LIDHJEAUTORIZIM  where T_LIDHJEAUTORIZIM.IDSTATUSDOK=1 
			AND IDAUTORIZIMEKOKA in (select IDAUTORIZIMKOKA  from T_AUTORIZIMTRUPI  where IDPERDORUESI=(SELECT IDPERDORUES FROM T_PERDORUESI WHERE IDSTATUSDOK=1 AND PERDORUESUSERNAME=''' + @PERDORUES + ''')) 
			AND IDLLOJI in (select idllojbuxheti from T_LLOJBUXHETI  where KODLLOJBUXHETI=''KonfigurimDok'') AND T_LIDHJEAUTORIZIM.DTKRIJIMI> '''+  CONVERT(VARCHAR(200), @DTFUNDITLEXUAR, 120)  + ''')
			OR T_KONFIGAMBJENTE.IDKONFIGAMBJENTE not in (select idlidhese from T_LIDHJEAUTORIZIM where IDLLOJI in (select idllojbuxheti from T_LLOJBUXHETI  where KODLLOJBUXHETI=''KonfigurimDok'') 
			AND T_LIDHJEAUTORIZIM.IDSTATUSDOK=1)) AND T_NDERMARJE.IDSTATUSDOK = 1  '
			end
	
ELSE 
begin
	SET @AUTORIZIM = ''

end
	SET @SHPREHJE1 = '

	DECLARE @TABELE TABLE(IDNRAUTOM T_AUTO_NUM, KODINRAUTOM T_KOD_VAR, FILLONNRAUTOM BIGINT, MBARONNRAUTOM BIGINT, HAPINRAUTOM BIGINT, DREJTIMINRAUTOM int, NGADATA T_DATE, DERIME T_DATE, MAJTASNRAUTOM T_KOD_VAR, DJATHTASNRAUTOM T_KOD_VAR, PERIUDHANRAUTOM T_AUTO_NUM, GJATESIANRAUTOM int, IDSTATUSDOK T_FOR_KEY, KATEGORIA T_FOR_KEY, INTERVALI BIGINT, NRPARERANGE VARCHAR(MAX), NRFUNDITRANGE VARCHAR(MAX), Aktiv bit, NRFUNDITPERDORUR VARCHAR(MAX), DATENRAUTOFUNDIT DATETIME)

	INSERT INTO @TABELE
	
	SELECT IDNRAUTOM, KODINRAUTOM, FILLONNRAUTOM, MBARONNRAUTOM, HAPINRAUTOM, DREJTIMINRAUTOM, NGADATA, DERIME, MAJTASNRAUTOM, DJATHTASNRAUTOM, PERIUDHANRAUTOM, GJATESIANRAUTOM, IDSTATUSDOK, KATEGORIA, 
	INTERVALI, 
	CASE WHEN GJATESIANRAUTOM = 0 THEN MAJTASNRAUTOM + '''' + SHIFRAPARERANGE + '''' + DJATHTASNRAUTOM 
	ELSE
		CASE WHEN SHIFRAPARERANGE >=0
			THEN 
				(CASE WHEN LEN(MAJTASNRAUTOM + '''' + SHIFRAPARERANGE + '''' + DJATHTASNRAUTOM) < GJATESIANRAUTOM 
					THEN MAJTASNRAUTOM + '''' + REPLICATE(''0'', GJATESIANRAUTOM - LEN(MAJTASNRAUTOM + '''' + SHIFRAPARERANGE + '''' + DJATHTASNRAUTOM)) + '''' + SHIFRAPARERANGE + ''''+ DJATHTASNRAUTOM
					ELSE MAJTASNRAUTOM + '''' + SHIFRAPARERANGE + '''' + DJATHTASNRAUTOM END)  
			ELSE				
				(CASE WHEN LEN(MAJTASNRAUTOM + '''' + SHIFRAPARERANGE + '''' + DJATHTASNRAUTOM) - 1 < GJATESIANRAUTOM 
					THEN MAJTASNRAUTOM + '''' + REPLICATE(''0'', GJATESIANRAUTOM - (LEN(MAJTASNRAUTOM + '''' + SHIFRAPARERANGE + '''' + DJATHTASNRAUTOM) - 1)) + '''' + SHIFRAPARERANGE + ''''+ DJATHTASNRAUTOM
					ELSE MAJTASNRAUTOM + '''' + SHIFRAPARERANGE + '''' + DJATHTASNRAUTOM END)					
			END
	END AS NRPARERANGE,
	
	CASE WHEN GJATESIANRAUTOM = 0 THEN MAJTASNRAUTOM + '''' + SHIFRAFUNDITRANGE + '''' + DJATHTASNRAUTOM 
	ELSE 
		CASE WHEN SHIFRAFUNDITRANGE >=0
			THEN
				(CASE WHEN LEN(MAJTASNRAUTOM + '''' + SHIFRAFUNDITRANGE + '''' + DJATHTASNRAUTOM) < GJATESIANRAUTOM 
					THEN MAJTASNRAUTOM + '''' + REPLICATE(''0'', GJATESIANRAUTOM - LEN(MAJTASNRAUTOM + '''' + SHIFRAFUNDITRANGE + '''' + DJATHTASNRAUTOM)) + '''' + SHIFRAFUNDITRANGE + '''' + DJATHTASNRAUTOM
					ELSE MAJTASNRAUTOM + '''' + SHIFRAFUNDITRANGE + '''' + DJATHTASNRAUTOM END) 
			ELSE
				(CASE WHEN LEN(MAJTASNRAUTOM + '''' + SHIFRAFUNDITRANGE + '''' + DJATHTASNRAUTOM) - 1 < GJATESIANRAUTOM 
					THEN MAJTASNRAUTOM + '''' + REPLICATE(''0'', GJATESIANRAUTOM - (LEN(MAJTASNRAUTOM + '''' + SHIFRAFUNDITRANGE + '''' + DJATHTASNRAUTOM) - 1)) + '''' + SHIFRAFUNDITRANGE + '''' + DJATHTASNRAUTOM
					ELSE MAJTASNRAUTOM + '''' + SHIFRAFUNDITRANGE + '''' + DJATHTASNRAUTOM END) 
		END
	END AS NRFUNDITRANGE, 
	Aktiv, NRFUNDITPERDORUR, DATENRAUTOFUNDIT
	FROM (
	SELECT T_NRAUTOM.IDNRAUTOM, T_NRAUTOM.KODINRAUTOM, T_NRAUTOM.FILLONNRAUTOM, T_NRAUTOM.MBARONNRAUTOM, T_NRAUTOM.HAPINRAUTOM, T_NRAUTOM.DREJTIMINRAUTOM, T_NRAUTOM.NGADATA, T_NRAUTOM.DERIME, 
	T_NRAUTOM.MAJTASNRAUTOM, T_NRAUTOM.DJATHTASNRAUTOM, T_NRAUTOM.PERIUDHANRAUTOM, T_NRAUTOM.GJATESIANRAUTOM, T_NRAUTOM.IDSTATUSDOK, T_NRAUTOM.KATEGORIA, T_NRAUTOM.INTERVALI,
	T_KONFIGAMBJENTE.KODKONFIGAMBJENTE,	
	
	0 AS Aktiv, ''NaN'' as NRFUNDITPERDORUR, ISNULL(T_NRAUTOMATIKFUNDIT.DATA, GETDATE()) AS DATENRAUTOFUNDIT, 
	
	CASE WHEN T_NRAUTOM.DREJTIMINRAUTOM = 0 
		THEN CONVERT(VARCHAR, ISNULL(SUBSTRING(T_NRAUTOMATIKFUNDIT.VLERA, LEN(T_NRAUTOM.MAJTASNRAUTOM) + 1, LEN(T_NRAUTOMATIKFUNDIT.VLERA) - LEN(T_NRAUTOM.DJATHTASNRAUTOM) - Len(T_NRAUTOM.MAJTASNRAUTOM)) + T_NRAUTOM.HAPINRAUTOM, T_NRAUTOM.FILLONNRAUTOM))
		ELSE CONVERT(VARCHAR, ISNULL(SUBSTRING(T_NRAUTOMATIKFUNDIT.VLERA, LEN(T_NRAUTOM.MAJTASNRAUTOM) + 1, LEN(T_NRAUTOMATIKFUNDIT.VLERA) - LEN(T_NRAUTOM.DJATHTASNRAUTOM) - Len(T_NRAUTOM.MAJTASNRAUTOM)) - T_NRAUTOM.HAPINRAUTOM, T_NRAUTOM.FILLONNRAUTOM))
	END AS SHIFRAPARERANGE,
	
	CASE WHEN T_NRAUTOM.DREJTIMINRAUTOM = 0 
		THEN CONVERT(VARCHAR, ISNULL(SUBSTRING(T_NRAUTOMATIKFUNDIT.VLERA, LEN(T_NRAUTOM.MAJTASNRAUTOM) + 1, LEN(T_NRAUTOMATIKFUNDIT.VLERA) - LEN(T_NRAUTOM.DJATHTASNRAUTOM) - Len(T_NRAUTOM.MAJTASNRAUTOM)) + T_NRAUTOM.HAPINRAUTOM * T_NRAUTOM.INTERVALI, T_NRAUTOM.FILLONNRAUTOM + (T_NRAUTOM.HAPINRAUTOM * (T_NRAUTOM.INTERVALI - 1))))
		ELSE CONVERT(VARCHAR, ISNULL(SUBSTRING(T_NRAUTOMATIKFUNDIT.VLERA, LEN(T_NRAUTOM.MAJTASNRAUTOM) + 1, LEN(T_NRAUTOMATIKFUNDIT.VLERA) - LEN(T_NRAUTOM.DJATHTASNRAUTOM) - Len(T_NRAUTOM.MAJTASNRAUTOM)) - T_NRAUTOM.HAPINRAUTOM * T_NRAUTOM.INTERVALI, T_NRAUTOM.FILLONNRAUTOM - (T_NRAUTOM.HAPINRAUTOM * (T_NRAUTOM.INTERVALI - 1))))
	END AS SHIFRAFUNDITRANGE

	FROM T_NRAUTOM
		INNER JOIN T_ATRIBUTETRUPI ON T_ATRIBUTETRUPI.IDNRAUTOMATIK = T_NRAUTOM.IDNRAUTOM
		INNER JOIN T_KONFIGAMBJENTE ON T_ATRIBUTETRUPI.IDKONFIGAMBJENTE = T_KONFIGAMBJENTE.IDKONFIGAMBJENTE
		INNER JOIN T_NDERMARJE ON T_NRAUTOM.IDNDERMARJE = T_NDERMARJE.IDNDERMARJE
		LEFT OUTER JOIN T_NRAUTOMATIKFUNDIT ON T_NRAUTOM.IDNRAUTOM = T_NRAUTOMATIKFUNDIT.IDNRAUTOM 
			AND CONVERT(DATE, T_NRAUTOMATIKFUNDIT.DATA, 103) <= (CASE WHEN T_NRAUTOM.PERIUDHANRAUTOM = 1 THEN CONVERT(DATE, GETDATE(), 103)
				WHEN T_NRAUTOM.PERIUDHANRAUTOM = 2 THEN CONVERT(DATE, DATEADD(s,-1,DATEADD(mm, DATEDIFF(m,0,GETDATE())+1,0)), 103) 
				WHEN T_NRAUTOM.PERIUDHANRAUTOM = 3 THEN CONVERT(DATE, DATEADD(yy, DATEDIFF(yy,0, getdate()) + 1, -1) , 103) 
				ELSE CONVERT(DATE, ''31/12/9999'', 103) END)

			AND CONVERT(DATE, T_NRAUTOMATIKFUNDIT.DATA, 103) >= (case when T_NRAUTOM.PERIUDHANRAUTOM = 1 THEN CONVERT(DATE, GETDATE(), 103)
				WHEN T_NRAUTOM.PERIUDHANRAUTOM = 2 THEN CONVERT(DATE, DATEADD(month, DATEDIFF(month, 0, GETDATE()), 0), 103)
				WHEN T_NRAUTOM.PERIUDHANRAUTOM = 3 THEN CONVERT(DATE, DATEADD(yy, DATEDIFF(yy,0,getdate()), 0), 103)
				ELSE CONVERT(DATE, ''01/01/1900'', 103) END)'

SET @SHPREHJE2='
	WHERE T_NRAUTOM.KATEGORIA IN (1, 2, 3, 6) AND CONVERT(DATE, GETDATE(), 103) <= CONVERT(DATE, T_NRAUTOM.DERIME, 103)
		AND T_KONFIGAMBJENTE.IDKATDOK IN (1, 2, 3, 6) AND T_KONFIGAMBJENTE.IDSTATUSDOK = 1 AND T_KONFIGAMBJENTE.LLOJI IN (2, 3)
		'+@AUTORIZIM+'
		AND T_NDERMARJE.NDERMARJEKODI=''' + @NDERMARRJEKOD + '''
		AND ' + (CASE WHEN @IDNRAUTO='' THEN ' 1=1 ' ELSE (CASE WHEN @IDNRAUTOIN = 1 THEN ' T_NRAUTOM.IDNRAUTOM IN ' + @IDNRAUTO ELSE ' T_NRAUTOM.IDNRAUTOM NOT IN ' + @IDNRAUTO END) END) + '
		AND T_NRAUTOM.IDNRAUTOM NOT IN (SELECT IDNRAUTO 
										FROM T_NRAUTOM_DERGUARMOBILE 
											INNER JOIN T_NRAUTOM  ON T_NRAUTOM_DERGUARMOBILE.IDNRAUTO = T_NRAUTOM.IDNRAUTOM
										WHERE KONFIRMUAR=0 AND UUID = ''' + @UUID + ''' AND NDERMARJEKOD=''' + @NDERMARRJEKOD  + '''
											AND CONVERT(DATE, GETDATE(), 103) <= CONVERT(DATE, T_NRAUTOM.DERIME, 103)
											AND CONVERT(DATE, T_NRAUTOM_DERGUARMOBILE.DATENRFUNDIT, 103) <= (CASE WHEN T_NRAUTOM.PERIUDHANRAUTOM = 1 THEN CONVERT(DATE, GETDATE(), 103)
												WHEN T_NRAUTOM.PERIUDHANRAUTOM = 2 THEN DATEADD(s,-1,DATEADD(mm, DATEDIFF(m,0,GETDATE())+1,0))  
												WHEN T_NRAUTOM.PERIUDHANRAUTOM = 3 THEN DATEADD(yy, DATEDIFF(yy,0, getdate()) + 1, -1) 
												ELSE CONVERT(DATE, ''31/12/9999'', 103) END)

											AND CONVERT(DATE, T_NRAUTOM_DERGUARMOBILE.DATENRFUNDIT, 103) >= (case when T_NRAUTOM.PERIUDHANRAUTOM = 1 THEN CONVERT(DATE, GETDATE(), 103)
												WHEN T_NRAUTOM.PERIUDHANRAUTOM = 2 THEN DATEADD(month, DATEDIFF(month, 0, GETDATE()), 0) 
												WHEN T_NRAUTOM.PERIUDHANRAUTOM = 3 THEN DATEADD(yy, DATEDIFF(yy,0,getdate()), 0)
												ELSE CONVERT(DATE, ''01/01/1900'', 103) END)) '

	
set @SHPREHJE4=	' 
	) AS TABELAPARE 
	WHERE (TABELAPARE.MBARONNRAUTOM = 0 
			OR (TABELAPARE.MBARONNRAUTOM <> 0 
				AND ((TABELAPARE.DREJTIMINRAUTOM = 0 AND TABELAPARE.SHIFRAFUNDITRANGE <= TABELAPARE.MBARONNRAUTOM AND TABELAPARE.SHIFRAPARERANGE <= TABELAPARE.MBARONNRAUTOM )
				OR (TABELAPARE.DREJTIMINRAUTOM = 1 AND TABELAPARE.SHIFRAFUNDITRANGE >= TABELAPARE.MBARONNRAUTOM AND TABELAPARE.SHIFRAPARERANGE >= TABELAPARE.MBARONNRAUTOM))
				)
			)
	AND (TABELAPARE.GJATESIANRAUTOM = 0 
			OR (TABELAPARE.GJATESIANRAUTOM <> 0 AND 
				((TABELAPARE.SHIFRAFUNDITRANGE < 0 AND LEN(MAJTASNRAUTOM + '''' + SHIFRAPARERANGE + '''' + DJATHTASNRAUTOM) - 1 <= GJATESIANRAUTOM 
													AND LEN(MAJTASNRAUTOM + '''' + SHIFRAFUNDITRANGE + '''' + DJATHTASNRAUTOM) - 1 <= GJATESIANRAUTOM)
				OR (TABELAPARE.SHIFRAFUNDITRANGE >= 0 AND LEN(MAJTASNRAUTOM + '''' + SHIFRAPARERANGE + '''' + DJATHTASNRAUTOM) <= GJATESIANRAUTOM
														AND LEN(MAJTASNRAUTOM + '''' + SHIFRAFUNDITRANGE + '''' + DJATHTASNRAUTOM) <= GJATESIANRAUTOM))
				)
			)
	GROUP BY IDNRAUTOM, KODINRAUTOM, FILLONNRAUTOM, MBARONNRAUTOM, HAPINRAUTOM, DREJTIMINRAUTOM, NGADATA, DERIME, MAJTASNRAUTOM, DJATHTASNRAUTOM, PERIUDHANRAUTOM, GJATESIANRAUTOM, IDSTATUSDOK, KATEGORIA, 
	INTERVALI, SHIFRAPARERANGE, SHIFRAFUNDITRANGE, Aktiv, NRFUNDITPERDORUR, DATENRAUTOFUNDIT
	'
	
	SET @SHPREHJE3 = 'SELECT *	
	FROM @TABELE 

	UNION ALL

	SELECT T_NRAUTOM.IDNRAUTOM, T_NRAUTOM.KODINRAUTOM, T_NRAUTOM.FILLONNRAUTOM, T_NRAUTOM.MBARONNRAUTOM, T_NRAUTOM.HAPINRAUTOM, T_NRAUTOM.DREJTIMINRAUTOM, T_NRAUTOM.NGADATA, T_NRAUTOM.DERIME, 
	T_NRAUTOM.MAJTASNRAUTOM, T_NRAUTOM.DJATHTASNRAUTOM, T_NRAUTOM.PERIUDHANRAUTOM, T_NRAUTOM.GJATESIANRAUTOM, T_NRAUTOM.IDSTATUSDOK, T_NRAUTOM.KATEGORIA, T_NRAUTOM.INTERVALI,
	T_NRAUTOM_DERGUARMOBILE.NRPARERANGE, T_NRAUTOM_DERGUARMOBILE.NRFUNDITRANGE, 0 AS Aktiv, ''NaN'' as NRFUNDITPERDORUR, DATENRFUNDIT
	FROM T_NRAUTOM
		INNER JOIN T_NRAUTOM_DERGUARMOBILE ON T_NRAUTOM_DERGUARMOBILE.IDNRAUTO = T_NRAUTOM.IDNRAUTOM
			AND CONVERT(DATE, T_NRAUTOM_DERGUARMOBILE.DATENRFUNDIT, 103) <= (CASE WHEN T_NRAUTOM.PERIUDHANRAUTOM = 1 THEN CONVERT(DATE, GETDATE(), 103)
				WHEN T_NRAUTOM.PERIUDHANRAUTOM = 2 THEN DATEADD(s,-1,DATEADD(mm, DATEDIFF(m,0,GETDATE())+1,0))  
				WHEN T_NRAUTOM.PERIUDHANRAUTOM = 3 THEN DATEADD(yy, DATEDIFF(yy,0, getdate()) + 1, -1) 
				ELSE CONVERT(DATE, ''31/12/9999'', 103) END)

			AND CONVERT(DATE, T_NRAUTOM_DERGUARMOBILE.DATENRFUNDIT, 103) >= (case when T_NRAUTOM.PERIUDHANRAUTOM = 1 THEN CONVERT(DATE, GETDATE(), 103)
				WHEN T_NRAUTOM.PERIUDHANRAUTOM = 2 THEN DATEADD(month, DATEDIFF(month, 0, GETDATE()), 0) 
				WHEN T_NRAUTOM.PERIUDHANRAUTOM = 3 THEN DATEADD(yy, DATEDIFF(yy,0,getdate()), 0)
				ELSE CONVERT(DATE, ''01/01/1900'', 103) END)
		INNER JOIN T_NDERMARJE ON T_NRAUTOM.IDNDERMARJE=T_NDERMARJE.IDNDERMARJE
		INNER JOIN T_ATRIBUTETRUPI ON T_ATRIBUTETRUPI.IDNRAUTOMATIK = T_NRAUTOM.IDNRAUTOM
		INNER JOIN T_KONFIGAMBJENTE ON T_ATRIBUTETRUPI.IDKONFIGAMBJENTE = T_KONFIGAMBJENTE.IDKONFIGAMBJENTE
	WHERE T_NRAUTOM_DERGUARMOBILE.KONFIRMUAR=0 AND T_NRAUTOM_DERGUARMOBILE.UUID=''' + @UUID + ''' AND T_NRAUTOM_DERGUARMOBILE.NDERMARJEKOD=''' + @NDERMARRJEKOD + '''
		AND T_NDERMARJE.NDERMARJEKODI=''' + @NDERMARRJEKOD + ''' AND CONVERT(DATE, GETDATE(), 103) <= CONVERT(DATE, T_NRAUTOM.DERIME, 103)
		AND ' + (CASE WHEN @IDNRAUTO='' THEN ' 1=1 ' ELSE (CASE WHEN @IDNRAUTOIN = 1 THEN ' T_NRAUTOM.IDNRAUTOM IN ' + @IDNRAUTO ELSE ' T_NRAUTOM.IDNRAUTOM NOT IN ' + @IDNRAUTO END) END) + '
	GROUP BY T_NRAUTOM.IDNRAUTOM, T_NRAUTOM.KODINRAUTOM, T_NRAUTOM.FILLONNRAUTOM, T_NRAUTOM.MBARONNRAUTOM, T_NRAUTOM.HAPINRAUTOM, T_NRAUTOM.DREJTIMINRAUTOM, T_NRAUTOM.NGADATA, T_NRAUTOM.DERIME, 
	T_NRAUTOM.MAJTASNRAUTOM, T_NRAUTOM.DJATHTASNRAUTOM, T_NRAUTOM.PERIUDHANRAUTOM, T_NRAUTOM.GJATESIANRAUTOM, T_NRAUTOM.IDSTATUSDOK, T_NRAUTOM.KATEGORIA, T_NRAUTOM.INTERVALI,
	T_NRAUTOM_DERGUARMOBILE.NRPARERANGE, T_NRAUTOM_DERGUARMOBILE.NRFUNDITRANGE, DATENRFUNDIT

	DECLARE @IDNRAUTOM NUMERIC(18, 0) 	
	DECLARE @NRPARERANGE VARCHAR(MAX)
	DECLARE @NRFUNDITRANGE VARCHAR(MAX)
	DECLARE @DATENRFUNDIT DATETIME
	DECLARE @PERIUDHA INT

	DECLARE vend_cursor CURSOR
		FOR 
			SELECT TAB.IDNRAUTOM, TAB.NRPARERANGE, TAB.NRFUNDITRANGE, TAB.DATENRAUTOFUNDIT, TAB.PERIUDHANRAUTOM
			FROM @TABELE TAB

		OPEN vend_cursor
		FETCH NEXT FROM vend_cursor into @IDNRAUTOM, @NRPARERANGE, @NRFUNDITRANGE, @DATENRFUNDIT, @PERIUDHA

		WHILE @@FETCH_STATUS = 0
		BEGIN

		IF NOT EXISTS(SELECT IDNRAUTOFUNDIT 
					  FROM T_NRAUTOMATIKFUNDIT
						INNER JOIN T_NRAUTOM ON T_NRAUTOM.IDNRAUTOM = T_NRAUTOMATIKFUNDIT.IDNRAUTOM 
					  WHERE T_NRAUTOMATIKFUNDIT.IDNRAUTOM=@IDNRAUTOM 
						AND CONVERT(DATE, T_NRAUTOMATIKFUNDIT.DATA, 103) <= (CASE WHEN T_NRAUTOM.PERIUDHANRAUTOM = 1 THEN CONVERT(DATE, GETDATE(), 103)
							WHEN T_NRAUTOM.PERIUDHANRAUTOM = 2 THEN CONVERT(DATE, DATEADD(s,-1,DATEADD(mm, DATEDIFF(m,0,GETDATE())+1,0)), 103)  
							WHEN T_NRAUTOM.PERIUDHANRAUTOM = 3 THEN CONVERT(DATE, DATEADD(yy, DATEDIFF(yy,0, getdate()) + 1, -1), 103)
							ELSE CONVERT(DATE, ''31/12/9999'', 103) END)

						AND CONVERT(DATE, T_NRAUTOMATIKFUNDIT.DATA, 103) >= (case when T_NRAUTOM.PERIUDHANRAUTOM = 1 THEN CONVERT(DATE, GETDATE(), 103)
							WHEN T_NRAUTOM.PERIUDHANRAUTOM = 2 THEN CONVERT(DATE, DATEADD(month, DATEDIFF(month, 0, GETDATE()), 0), 103) 
							WHEN T_NRAUTOM.PERIUDHANRAUTOM = 3 THEN CONVERT(DATE, DATEADD(yy, DATEDIFF(yy,0,getdate()), 0), 103)
							ELSE CONVERT(DATE, ''01/01/1900'', 103) END)
					  )
		BEGIN
			INSERT INTO T_NRAUTOMATIKFUNDIT(IDNRAUTOM, DATA, VLERA, IDPERDORUESI, IDNDERMARJE, IDSTATUSDOK, DTKRIJIMI)
			VALUES(@IDNRAUTOM, GETDATE(), @NRFUNDITRANGE, (SELECT IDPERDORUES FROM T_PERDORUESI WHERE IDSTATUSDOK=1 AND PERDORUESUSERNAME=''' + @PERDORUES + '''), 
				(SELECT IDNDERMARJE FROM T_NDERMARJE WHERE IDSTATUSDOK = 1 AND NDERMARJEKODI = ''' + @NDERMARRJEKOD + '''), 1, GETDATE())
		END

		ELSE 
		BEGIN
			IF (@PERIUDHA = 1)
				BEGIN
					UPDATE T_NRAUTOMATIKFUNDIT
					SET VLERA=@NRFUNDITRANGE
					WHERE IDNRAUTOM=@IDNRAUTOM AND CONVERT(DATE, T_NRAUTOMATIKFUNDIT.DATA, 103) = CONVERT(DATE, GETDATE(), 103)
									
				END
			ELSE IF (@PERIUDHA = 2)
				BEGIN
					UPDATE T_NRAUTOMATIKFUNDIT
					SET VLERA=@NRFUNDITRANGE
					WHERE IDNRAUTOM=@IDNRAUTOM AND CONVERT(DATE, T_NRAUTOMATIKFUNDIT.DATA, 103) >= CONVERT(DATE, DATEADD(month, DATEDIFF(month, 0, GETDATE()), 0), 103)
									AND CONVERT(DATE, T_NRAUTOMATIKFUNDIT.DATA, 103) <= CONVERT(DATE, DATEADD(s,-1,DATEADD(mm, DATEDIFF(m,0,GETDATE())+1,0)), 103) 
				END
			ELSE IF (@PERIUDHA = 3)
				BEGIN
					UPDATE T_NRAUTOMATIKFUNDIT
					SET VLERA=@NRFUNDITRANGE
					WHERE IDNRAUTOM=@IDNRAUTOM  AND (CONVERT(DATE, DATA, 103) >= CONVERT(DATE, DATEADD(yy, DATEDIFF(yy, 0, GETDATE()), 0), 103))
									AND (CONVERT(DATE, DATA, 103) <= CONVERT(DATE, DATEADD(yy, DATEDIFF(yy, 0, GETDATE()) + 1, - 1), 103))
				END
			ELSE
				BEGIN
					UPDATE T_NRAUTOMATIKFUNDIT
					SET VLERA=@NRFUNDITRANGE
					WHERE IDNRAUTOM=@IDNRAUTOM
				END
		END

		IF NOT EXISTS(SELECT IDAUTO 
					  FROM T_NRAUTOM_DERGUARMOBILE 
					  WHERE IDNRAUTO=@IDNRAUTOM AND UUID = ''' + @UUID + ''' AND NDERMARJEKOD = ''' + @NDERMARRJEKOD + ''' AND NRPARERANGE=@NRPARERANGE AND NRFUNDITRANGE=@NRFUNDITRANGE AND KONFIRMUAR=0)
		BEGIN
			INSERT INTO T_NRAUTOM_DERGUARMOBILE(IDNRAUTO, NRPARERANGE, NRFUNDITRANGE, KONFIRMUAR, DATEDERGUAR, UUID, NDERMARJEKOD, DATENRFUNDIT)
			VALUES(@IDNRAUTOM, @NRPARERANGE, @NRFUNDITRANGE, 0, GETDATE(), ''' + @UUID + ''', ''' + @NDERMARRJEKOD + ''', @DATENRFUNDIT)
		END

		FETCH NEXT FROM vend_cursor into @IDNRAUTOM, @NRPARERANGE, @NRFUNDITRANGE, @DATENRFUNDIT, @PERIUDHA
		END
		CLOSE vend_cursor
		DEALLOCATE vend_cursor
	'

	PRINT(@SHPREHJE1) 
	PRINT(@SHPREHJE2)
	PRINT(@SHPREHJE4)
	PRINT(@SHPREHJE3)
	EXEC(@SHPREHJE1 + @SHPREHJE2 + @SHPREHJE4 + @SHPREHJE3)
END
GO
IF OBJECT_ID(N'dbo.prc_Integrim_merrPunesimeshTePamare') IS NOT NULL DROP PROCEDURE [dbo].[prc_Integrim_merrPunesimeshTePamare];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[prc_Integrim_merrPunesimeshTePamare] 
AS
BEGIN

SELECT        id, idcard, appointment_type, position_code, position_name, position_status, force_code, force_name, unit, unit_name, sector_code, sector_name, start_date, 
                         end_date, modified_datetime, statusWebi

FROM            T_TEMP_PUNESIM
where statusWebi=0 and unit in ('6001','6002','5001')

END
GO
IF OBJECT_ID(N'dbo.prc_Integrim_merrPunonjesTePamare') IS NOT NULL DROP PROCEDURE [dbo].[prc_Integrim_merrPunonjesTePamare];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[prc_Integrim_merrPunonjesTePamare] 
AS
BEGIN

SELECT id,idcard, firstname, lastname, fathername, birthday, gender, address, address_city, njesia, grada, modified_datetime, statusWebi from t_temp_Punonjes
where statusWebi=0 and njesia in ('6001','6002','5001')

END
GO
IF OBJECT_ID(N'dbo.prc_Integrim_updateExportKoka') IS NOT NULL DROP PROCEDURE [dbo].[prc_Integrim_updateExportKoka];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[prc_Integrim_updateExportKoka] 
@KOKASHITJEID NUMERIC(18,0),
@EMERTABELE VARCHAR(5000),
@NDERMARRJEKODI T_KOD_VAR,
@EMERKONFIGURIMI T_PERSHKRIM,
@FUSHAPERBASHKETEMERTIMI T_PERSHKRIM
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;
	DECLARE @KOMANDASQL VARCHAR(8000)
	DECLARE @FUSHAPERBASHKET VARCHAR(8000)

		SET @FUSHAPERBASHKET = (SELECT (SELECT '[' + T_TRUPIFORMATIMPORTI.EMERIMPORTI + ']' FROM T_TRUPIFORMATIMPORTI  
	LEFT OUTER JOIN T_KONTROLLEGRIDA ON T_TRUPIFORMATIMPORTI.IDKONTROLL = T_KONTROLLEGRIDA.ID AND T_TRUPIFORMATIMPORTI.TIPI = 2 AND SHFAQIMPORTI = 1
	WHERE  T_TRUPIFORMATIMPORTI.IDKOKA = T_KOKAFORMATIMPORTI.IDKOKA  AND T_TRUPIFORMATIMPORTI.FUSHEKOKEAPOTRUPI = 3 AND T_KONTROLLEGRIDA.EMERIMPORTI = @FUSHAPERBASHKETEMERTIMI)
	FROM T_KONFIGEXPORTI 
	INNER JOIN T_KOKAFORMATIMPORTI ON T_KONFIGEXPORTI.FORMATI = T_KOKAFORMATIMPORTI.IDKOKA
	INNER JOIN T_NDERMARJE ON T_KONFIGEXPORTI.IDNDERMARJE = T_NDERMARJE.IDNDERMARJE
	WHERE T_KONFIGEXPORTI.IDSTATUSDOK = 1 AND T_NDERMARJE.IDSTATUSDOK = 1 AND T_KOKAFORMATIMPORTI.IDSTATUSDOK = 1 AND NDERMARJEKODI = @NDERMARRJEKODI AND EMER = @EMERKONFIGURIMI AND T_KONFIGEXPORTI.LLOJI = 2)

	SET @KOMANDASQL = 'UPDATE ' + @EMERTABELE + ' SET LEXUAR = 1, DTLEXIMI = GETDATE() WHERE ' + @FUSHAPERBASHKET + ' = ' + CONVERT(VARCHAR, @KOKASHITJEID)
	
	EXEC(@KOMANDASQL)
END
GO
IF OBJECT_ID(N'dbo.prc_Integrim_updateExportKokaPaTrup') IS NOT NULL DROP PROCEDURE [dbo].[prc_Integrim_updateExportKokaPaTrup];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[prc_Integrim_updateExportKokaPaTrup] 
@KODIVLERE  T_PERSHKRIM,
@EMERTABELE VARCHAR(5000),
@NDERMARRJEKODI T_KOD_VAR,
@EMERKONFIGURIMI T_PERSHKRIM,
@KODIFUSHE T_PERSHKRIM
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;
	DECLARE @KOMANDASQL VARCHAR(8000)

	SET @KOMANDASQL = 'UPDATE ' + @EMERTABELE + ' SET LEXUAR = 1, DTLEXIMI = GETDATE() WHERE ' + @KODIFUSHE + ' = ''' +  @KODIVLERE + ''''
	
	EXEC(@KOMANDASQL)
END
GO
IF OBJECT_ID(N'dbo.prc_T_ALTERNATIVAKUSHTI_merrSipasId') IS NOT NULL DROP PROCEDURE [dbo].[prc_T_ALTERNATIVAKUSHTI_merrSipasId];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE procedure [dbo].[prc_T_ALTERNATIVAKUSHTI_merrSipasId] 
	
(
@IDALTERNATIVAKUSHTI T_AUTO_NUM 

)
AS
BEGIN

DECLARE @Err Int	

	 select * from T_ALTERNATIVAKUSHTI 

where IDALTERNATIVEKUSHTI =@IDALTERNATIVAKUSHTI 
	Set @Err = @@Error
	RETURN @Err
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
IF OBJECT_ID(N'dbo.prc_T_DITELEJE_kaPrerjeDatashLeja') IS NOT NULL DROP PROCEDURE [dbo].[prc_T_DITELEJE_kaPrerjeDatashLeja];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROCEDURE prc_T_DITELEJE_kaPrerjeDatashLeja(
	@DATEFILLIMI T_DATE,
	@DATEMBARIMI T_DATE,
	@IDPUNONJES T_FOR_KEY
)
AS

BEGIN
SELECT DATA = STUFF((
	SELECT	', ' +  Convert(varchar(10), DATEFILLIMI, 103) + ' - ' + Convert(varchar(10), DATEMBARIMI, 103)  
	FROM	T_DITELEJE
	LEFT JOIN (
		SELECT ID FROM T_DITELEJE
		WHERE IDPUNONJESI = @IDPUNONJES AND DATEFILLIMI = @DATEFILLIMI and DATEMBARIMI = @DATEMBARIMI AND IDSTATUSDOK = 1   
	) ekziston ON ekziston.ID = T_DITELEJE.ID
	WHERE	IDPUNONJESI = @IDPUNONJES AND IDSTATUSDOK = 1 AND (((DATEFILLIMI <= @DATEFILLIMI AND @DATEFILLIMI <= DATEMBARIMI) OR (DATEFILLIMI <= @DATEMBARIMI AND @DATEMBARIMI <= DATEMBARIMI)) 
		OR ((@DATEFILLIMI <= DATEFILLIMI AND DATEFILLIMI <= @DATEMBARIMI) OR (@DATEFILLIMI <= DATEMBARIMI AND DATEMBARIMI <= @DATEMBARIMI)))
		AND ekziston.ID IS NULL
		FOR XML PATH('')
),1, 1, '')
END
GO
IF OBJECT_ID(N'dbo.prc_T_EMAILRAPORT_upd') IS NOT NULL DROP PROCEDURE [dbo].[prc_T_EMAILRAPORT_upd];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROC prc_T_EMAILRAPORT_upd(
    @DateDergimi DATETIME, 
    @RaportePerUpdate varchar(255)
)
AS
BEGIN
    update t set t.DATE_DERGIMI = @DateDergimi 
    FROM T_EMAILRAPORT t
    join dbo.SPLIT_STRING(@RaportePerUpdate, ';') ON convert(int,splitdata) = t.IDRAPORTI
    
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
IF OBJECT_ID(N'dbo.prc_T_KARTA_merrSipasId') IS NOT NULL DROP PROCEDURE [dbo].[prc_T_KARTA_merrSipasId];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROCEDURE [dbo].[prc_T_KARTA_merrSipasId]
(
	@IDKARTA T_FOR_KEY
)
AS
BEGIN
	SELECT  IDKARTA as IdKarta
			,T_KARTA.KODI as Kodi
			,EMRI as Emri
			,EMAIL as Email
			,KONTAKT as Kontakt
			,AKTIV as Aktiv
			,T_KARTA.IDPOLITIKE as IdPolitike
			,IDKATEGORIZB as IdKategoriZB
			,T_KARTA.IDNDERMARJE as IdNdermarrje
			,T_KARTA.IDSTATUSDOK as IdStatusDok
			,IDKRIJUES as IdKrijues
			,IDMODIFIKUES as IdModifikues
			,T_KARTA.DTKRIJIMI as DtKrijimi
			,T_KARTA.DTMODIFIKIMI as DtModifikimi
			,STUFF((SELECT	DISTINCT ', ' + KODKLIENTFURNITOR
					FROM	T_LIDHJEKLIENTKARTA
							INNER JOIN	T_KLIENTFURNITOR
								ON	T_KLIENTFURNITOR.IDKLIENTFURNITOR = T_LIDHJEKLIENTKARTA.IDKLIENT
					WHERE	T_LIDHJEKLIENTKARTA.IDKARTA = T_KARTA.IDKARTA
					FOR XML PATH(''), TYPE).value('.', 'NVARCHAR(MAX)'), 1, 1, '') Klienti
			,TARGA AS Targa
			,SHOFERI AS Shoferi
			,T_POLITIKEKARTA.KODI as Politike
			,T_QYTETI.QYTETIEMRI as Qyteti 
			,DATELINDJA as Datelindja
			,T_KARTA.IDQYTETI as IdQyteti
			,ADRESA as Adresa
			,PERDORUESUSERNAME
			,DEPARTAMENTI as Departamenti
			,MODELI as Modeli
			,ID as Id
			,IDMENYREPAGESE as IdMenyrePagese
			,kz.KODKATEGORIZBRITJE + ';' + kz.PERSHKRIMKATEGORIZBRITJE + ';' + CONVERT(VARCHAR(30), kz.ZBRITJA) AS KategoriZB  
	FROM	T_KARTA
			INNER JOIN	T_PERDORUESI 
				ON T_KARTA.IDKRIJUES = T_PERDORUESI.IDPERDORUES
			INNER JOIN	T_POLITIKEKARTA
				ON	T_POLITIKEKARTA.IDPOLITIKE = T_KARTA.IDPOLITIKE
			LEFT JOIN	T_QYTETI
				ON	T_KARTA.IDQYTETI = T_QYTETI.IDQYTETI
			LEFT JOIN T_KOKAKATEGORIZBRITJE kz 
			    ON T_KARTA.IDKATEGORIZB = kz.IDKOKAKATEGORIZBRITJE
	WHERE	IDKARTA = @IDKARTA
                        
	RETURN @@Error	
END
GO
IF OBJECT_ID(N'dbo.prc_T_KARTA_merrSipasNdermarrjesALL') IS NOT NULL DROP PROCEDURE [dbo].[prc_T_KARTA_merrSipasNdermarrjesALL];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROCEDURE [dbo].[prc_T_KARTA_merrSipasNdermarrjesALL]
(
	@IDNDERMARJE T_FOR_KEY
)
AS
BEGIN
	SELECT  IDKARTA as IdKarta
			,T_KARTA.KODI as Kodi
			,EMRI as Emri
			,EMAIL as Email
			,KONTAKT as Kontakt
			,AKTIV as Aktiv
			,T_KARTA.IDPOLITIKE as IdPolitike
			,IDKATEGORIZB as IdKategoriZB
			,T_KARTA.IDNDERMARJE as IdNdermarrje
			,T_KARTA.IDSTATUSDOK as  IdStatusDok
			,IDKRIJUES as IdKrijues
			,IDMODIFIKUES as IdModifikues
			,T_KARTA.DTKRIJIMI as DtKrijimi
			,T_KARTA.DTMODIFIKIMI as DtModifikimi
			,STUFF((SELECT	DISTINCT ', ' + KODKLIENTFURNITOR
					FROM	T_LIDHJEKLIENTKARTA
							INNER JOIN	T_KLIENTFURNITOR
								ON	T_KLIENTFURNITOR.IDKLIENTFURNITOR = T_LIDHJEKLIENTKARTA.IDKLIENT
					WHERE	T_LIDHJEKLIENTKARTA.IDKARTA = T_KARTA.IDKARTA
					FOR XML PATH(''), TYPE).value('.', 'NVARCHAR(MAX)'), 1, 1, '') Klienti					 
			,TARGA AS Targa
			,ShOFERI AS Shoferi		
			,T_POLITIKEKARTA.KODI as Politike
			,T_QYTETI.QYTETIEMRI as Qyteti 
			,DATELINDJA as Datelindja
			,T_KARTA.IDQYTETI as IdQyteti
			,ADRESA as Adresa
			,PERDORUESUSERNAME
			,DEPARTAMENTI as Departamenti
			,MODELI as Modeli
			,ID as Id
			,IDMENYREPAGESE as IdMenyrePagese
			,kz.KODKATEGORIZBRITJE + ';' + kz.PERSHKRIMKATEGORIZBRITJE + ';' + CONVERT(VARCHAR(30), kz.ZBRITJA) AS KategoriZB 				 
	FROM	T_KARTA
			INNER JOIN	T_PERDORUESI 
				ON T_KARTA.IDKRIJUES = T_PERDORUESI.IDPERDORUES
			INNER JOIN	T_POLITIKEKARTA
				ON	T_POLITIKEKARTA.IDPOLITIKE = T_KARTA.IDPOLITIKE
			LEFT JOIN	T_QYTETI
				ON	T_KARTA.IDQYTETI = T_QYTETI.IDQYTETI
			LEFT JOIN T_KOKAKATEGORIZBRITJE kz 
			    ON T_KARTA.IDKATEGORIZB = kz.IDKOKAKATEGORIZBRITJE
	WHERE	T_KARTA.IDSTATUSDOK = 1 
			AND T_KARTA.IDNDERMARJE = @IDNDERMARJE 
                            
	RETURN @@Error	
END
GO
IF OBJECT_ID(N'dbo.prc_T_KATEGORISHPENZIMI_merrSipasIdDR') IS NOT NULL DROP PROCEDURE [dbo].[prc_T_KATEGORISHPENZIMI_merrSipasIdDR];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROCEDURE [dbo].[prc_T_KATEGORISHPENZIMI_merrSipasIdDR]

(
	@ID T_AUTO_NUM
)
AS
 BEGIN    SET NOCOUNT ON 

DECLARE @Err Int

	select nj.ID AS Id, nj.KODI AS Kodi, nj.PERSHKRIMI AS Pershkrimi,  nj.IDNDERMARJE AS IdNdermarje, nj.IDPERDORUESI AS IdPerdoruesi, nj.IDKRIJUESI AS IdKrijuesi,  NJ.IDSTATUSDOK AS IdStatusDok, NJ.DTKRIJIMI AS DtKrijimi,NJ.DTMODIFIKIMI AS DtModifikimi, nj.IDPRINDI as IdPrindi, nj.NIVELKATEGORIE as NivelKategorie, nj.KATEGORIAKTIVE as KategoriAktive, prind.KODI as KodPrindi , prind.PERSHKRIMI as PershkrimPrind, prind.NIVELKATEGORIE as NivelPrind
	from dbo.T_KATEGORISHPENZIMI as NJ 
	left outer join T_KATEGORISHPENZIMI prind on NJ.IDPRINDI = prind.ID
	where NJ.ID=@ID
	Set @Err = @@Error

	RETURN @Err
	
END
GO
IF OBJECT_ID(N'dbo.prc_T_KATEGORISHPENZIMI_merrSipasNdermarrjesDT') IS NOT NULL DROP PROCEDURE [dbo].[prc_T_KATEGORISHPENZIMI_merrSipasNdermarrjesDT];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROCEDURE [dbo].[prc_T_KATEGORISHPENZIMI_merrSipasNdermarrjesDT]

(
	@IDNDERMARJE varchar(20),
	@merrJoPrind T_BOOLEAN
)
AS
 BEGIN    SET NOCOUNT ON 

    DECLARE @Err Int;
	declare @KUSHT varchar(3000);
	DECLARE @QUERY VARCHAR(8000);

	if(@merrJoPrind = 1 ) 
		SET @KUSHT = ' and NJ.ID NOT IN (SELECT IDPRINDI FROM T_KATEGORISHPENZIMI WHERE IDNDERMARJE = ' + @IDNDERMARJE + '  AND IDSTATUSDOK<>2 AND IDPRINDI IS NOT NULL )  '
	 ELSE 
		SET @KUSHT = ' AND 1 = 1 ';
	 SET @QUERY = '
	select nj.ID AS Id, NJ.KODI AS Kodi, NJ.PERSHKRIMI AS Pershkrimi,  nj.IDNDERMARJE AS IdNdermarje, nj.IDPERDORUESI AS IdPerdoruesi, nj.IDKRIJUESI AS IdKrijuesi,  NJ.IDSTATUSDOK AS IdStatusDok, NJ.DTKRIJIMI AS DtKrijimi,NJ.DTMODIFIKIMI AS DtModifikimi, NJ.IDPRINDI as IdPrindi, NJ.NIVELKATEGORIE as NivelKategorie, NJ.KATEGORIAKTIVE as KategoriAktive, prind.KODI as KodPrindi , prind.PERSHKRIMI as PershkrimPrind, prind.NIVELKATEGORIE as NivelPrind
	from dbo.T_KATEGORISHPENZIMI as NJ 
	left outer join T_KATEGORISHPENZIMI prind on NJ.IDPRINDI = prind.ID
	where NJ.IDNDERMARJE = ' + @IDNDERMARJE + ' AND nj.idstatusdok<>2 ' + @KUSHT

    print (@QUERY)
	EXEC (@QUERY)
	
 
	Set @Err = @@Error

	RETURN @Err
	
END
GO
IF OBJECT_ID(N'dbo.prc_T_KLIENTFURNITOR_ktheKlientFurnitor') IS NOT NULL DROP PROCEDURE [dbo].[prc_T_KLIENTFURNITOR_ktheKlientFurnitor];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROCEDURE [dbo].[prc_T_KLIENTFURNITOR_ktheKlientFurnitor]
(
	@KODKLIENTFURNITOR T_pershkrim,
	@IDNDERMARJE T_FOR_KEY
)
AS
BEGIN

DECLARE @Err Int

SELECT	IDKLIENTFURNITOR, KODKLIENTFURNITOR,ll.NRLLOGARI, kf.IDLLOGARI, LLOJIKF, TITULLIKF, AKTIVITETIKF, EMERTIMIKF, EMERKERKRIMIKF, NIPTKF, QYTETIKF, SHTETIKF, TELKF, FAXKF, CELKF, EMAILKF, WEBPAGEKF,
		IBANKF, LLOGARIBANKAREKF, AKTIVKF,IDLLOGZBRITJE, IDLLOGARIDYTESORE, IDKUSHTEPAGESE, IDMETODA, MATURIMIKF, IDKATZBRITJE, LIMITPARALAJMERUES, LIMITBLLOKUES, IDKATEGORIKLIENTI, KUSHTEDERGIMI, MENYRATRASPORTIT,
		OFERTAAUTOMATIKE, VLERALIMITPOROSITUR, PRIORITETI, CMIMULET, kf.IDNIVELCMIMI, IDPERFAQESUESSHITJE, IDQENDERKOSTO, IDFUSHATA, ZBRITJEANALITIKE, ZBRITJETOTAL, kf.IDNDERMARJE, VITI, kf.IDPERDORUESI , 
		kf.IDKONFIG, ll2.NRLLOGARI as NRLLOGARIZBRITJE,kz.KODKATEGORIZBRITJE,kz.ZBRITJA, nc.PERSHKRIMNIVELCMIMI,kp.KODIKUSHTPAGESE,ash.KODIAGJENTSHITJE,nz.PERSHKRIMNIVELZBRITJE, q.QYTETIEMRI, KF.IDSTATUSDOK,
		KF.DTKRIJIMI, KF.DTMODIFIKIMI, KF.LICENCA, KF.SWIFT, KF.EMRIBANKA, KF.ADRESABANKA, gr1.KODGRUPI AS Grupim1KF, gr2.KODGRUPI AS Grupim2KF, gr3.KODGRUPI AS Grupim3KF, kf.NRTVSH AS NrTVSH ,o.KODI AS Objektiva,
		kf.IDOBJEKTIVAKOSTO IdObjektivaKosto, KF.IDKRIJUESI, T_PERDORUESI.PERDORUESEMRI as Krijuesi, IDNDERMARJEBIJ, LLOJPOROSIE, KUPON, ll3.NRLLOGARI AS NrLlogDytesor, kf.KOORDINATA.STAsText() AS Koordinata
		,ash2.KODIAGJENTSHITJE as KODIAGJENTSHITJE2, IDPERFAQESUESSHITJE2,KLIENTSPECIFIK, FERMER AS Fermer, AUTONGARKESE as AutoNgarkese, SHITJEPATVSH as ShitjePaTvsh, PERQINDJEAGJENTI as PerqindjeAgjenti, PERQINDJEAGJENTI2 as PerqindjeAgjenti2,PROSPEKT as Prospekt, EMAILPERPAJISJE AS EmailPerPajisje,
		IDKLIENTFURNITORKRYESOR as IdKlientFurnitorKryesor,kf.Shenime as Shenime, DATELINDJAKF AS DteDatelindjaKF, IDPERFAQESUESSHITJE3 AS IdPerfaqesuesShitje3,ash3.KODIAGJENTSHITJE AS KodPerfaqesuesShitje3,
		PERQINDJEAGJENTI3 AS PerqindjeAgjenti3,IDTVSH ,EMERTIMFATURE , kf.LLOGARITKOMISION , kf.KodIntegrimi, kf.KODIISKSH AS KodiISKSH, kf.MEDOGANE AS MeDogane, kf.TIPIID AS TIPIID,gr1.IDGRUPI AS IDGRUPIM1KF, gr2.IDGRUPI AS IDGRUPIM2KF, gr3.IDGRUPI AS IDGRUPIM3KF
FROM T_KLIENTFURNITOR kf 
	INNER JOIN T_LLOGARI ll on kf.IDLLOGARI = ll.IDLLOGARI
	LEFT OUTER JOIN T_LLOGARI ll2 on kf.IDLLOGZBRITJE = ll2.IDLLOGARI
	LEFT OUTER JOIN T_LLOGARI ll3 on kf.IDLLOGARIDYTESORE = ll3.IDLLOGARI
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

WHERE KODKLIENTFURNITOR = @KODKLIENTFURNITOR AND kf.IDNDERMARJE = @IDNDERMARJE  AND KF.IDSTATUSDOK<>2 and kf.prospekt <>1
                            
	Set @Err = @@Error

	RETURN @Err
	
END
GO
IF OBJECT_ID(N'dbo.prc_T_KLIENTFURNITOR_ktheKlientFurnitorID') IS NOT NULL DROP PROCEDURE [dbo].[prc_T_KLIENTFURNITOR_ktheKlientFurnitorID];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROCEDURE [dbo].[prc_T_KLIENTFURNITOR_ktheKlientFurnitorID]
(
	@IDKLIENTFURNITOR T_AUTO_NUM
)
AS
BEGIN

DECLARE @Err Int

SELECT IDKLIENTFURNITOR, KODKLIENTFURNITOR,ll.NRLLOGARI, kf.IDLLOGARI, LLOJIKF, TITULLIKF, AKTIVITETIKF, EMERTIMIKF, EMERKERKRIMIKF, NIPTKF, QYTETIKF, SHTETIKF, TELKF, FAXKF, CELKF, EMAILKF, 
		WEBPAGEKF, IBANKF, LLOGARIBANKAREKF, AKTIVKF,IDLLOGZBRITJE, IDLLOGARIDYTESORE, IDKUSHTEPAGESE, IDMETODA, MATURIMIKF, IDKATZBRITJE, LIMITPARALAJMERUES, LIMITBLLOKUES, IDKATEGORIKLIENTI, 
		KUSHTEDERGIMI, MENYRATRASPORTIT, OFERTAAUTOMATIKE, VLERALIMITPOROSITUR, PRIORITETI, CMIMULET, kf.IDNIVELCMIMI, IDPERFAQESUESSHITJE, IDQENDERKOSTO, IDFUSHATA, ZBRITJEANALITIKE, ZBRITJETOTAL,
		kf.IDNDERMARJE, VITI, kf.IDPERDORUESI, kf.IDKONFIG, ll2.NRLLOGARI as NRLLOGARIZBRITJE, kz.KODKATEGORIZBRITJE, kz.ZBRITJA, nc.PERSHKRIMNIVELCMIMI, kp.KODIKUSHTPAGESE, ash.KODIAGJENTSHITJE,
		nz.PERSHKRIMNIVELZBRITJE, q.QYTETIEMRI, KF.IDSTATUSDOK, KF.DTKRIJIMI, KF.DTMODIFIKIMI, KF.LICENCA, KF.SWIFT, KF.EMRIBANKA, KF.ADRESABANKA, gr1.KODGRUPI AS Grupim1KF, gr2.KODGRUPI AS Grupim2KF,
		gr3.KODGRUPI AS Grupim3KF, kf.NRTVSH AS NrTVSH, o.KODI AS Objektiva, kf.IDOBJEKTIVAKOSTO IdObjektivaKosto, KF.IDKRIJUESI, T_PERDORUESI.PERDORUESEMRI as Krijuesi, IDNDERMARJEBIJ, LLOJPOROSIE,
		KUPON, kf.KOORDINATA.STAsText() AS Koordinata, ash2.KODIAGJENTSHITJE KODIAGJENTSHITJE2, IDPERFAQESUESSHITJE2,KLIENTSPECIFIK, FERMER AS Fermer, AUTONGARKESE as AutoNgarkese,
		SHITJEPATVSH as ShitjePaTvsh, ll3.NRLLOGARI as NRLLOGDYTESOR, kf.PERQINDJEAGJENTI as PerqindjeAgjenti, kf.PERQINDJEAGJENTI2 as PerqindjeAgjenti2, PROSPEKT as Prospekt,
		EMAILPERPAJISJE AS EmailPerPajisje,IDKLIENTFURNITORKRYESOR as IdKlientFurnitorKryesor,kf.Shenime as Shenime,DATELINDJAKF as DteDatelindjaKF, IDPERFAQESUESSHITJE3 AS IdPerfaqesuesShitje3,
		ash3.KODIAGJENTSHITJE AS KodPerfaqesuesShitje3,PERQINDJEAGJENTI3 AS PerqindjeAgjenti3, IDTVSH ,Kf.EMERTIMFATURE , kf.LLOGARITKOMISION, kf.KodIntegrimi, kf.KODIISKSH  as KodiISKSH,
		kf.MEDOGANE AS MeDogane, kf.TIPIID AS TIPIID,gr1.IDGRUPI,
		gr1.IDGRUPI AS IDGRUPIM1KF, gr2.IDGRUPI AS IDGRUPIM2KF, gr3.IDGRUPI AS IDGRUPIM3KF
FROM t_klientfurnitor kf 
	LEFT JOIN T_LLOGARI ll on kf.IDLLOGARI = ll.IDLLOGARI 
	LEFT OUTER JOIN T_LLOGARI ll2 on kf.IDLLOGZBRITJE = ll2.IDLLOGARI
		LEFT OUTER JOIN T_LLOGARI ll3 on kf.IDLLOGARIDYTESORE = ll3.IDLLOGARI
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

WHERE idklientfurnitor = @IDKLIENTFURNITOR
                            
	Set @Err = @@Error

	RETURN @Err
	
END
GO
IF OBJECT_ID(N'dbo.prc_T_KLIENTFURNITOR_ktheKlientFurnitorIDMeAutorizim') IS NOT NULL DROP PROCEDURE [dbo].[prc_T_KLIENTFURNITOR_ktheKlientFurnitorIDMeAutorizim];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROCEDURE [dbo].[prc_T_KLIENTFURNITOR_ktheKlientFurnitorIDMeAutorizim]
(
	@IDKLIENTFURNITOR T_AUTO_NUM,
	@IDNDERMARJE T_FOR_KEY,
	@IDPERDORUES T_FOR_KEY
)
AS
BEGIN

DECLARE @Err Int
		    
SELECT	IDKLIENTFURNITOR as IdKlientFurnitor, KODKLIENTFURNITOR as KodKlientFurnitor, ll.NRLLOGARI as NrLlogKlientFurnitor, kf.IDLLOGARI as IdLlogari, LLOJIKF, TITULLIKF, AKTIVITETIKF, 
		EMERTIMIKF, EMERKERKRIMIKF, NIPTKF, QYTETIKF, SHTETIKF, TELKF, FAXKF, CELKF, EMAILKF, WEBPAGEKF, IBANKF, LLOGARIBANKAREKF, AKTIVKF,IDLLOGZBRITJE, IDLLOGARIDYTESORE, IDKUSHTEPAGESE, IDMETODA, MATURIMIKF,
		IDKATZBRITJE, LIMITPARALAJMERUES, LIMITBLLOKUES, IDKATEGORIKLIENTI, KUSHTEDERGIMI, MENYRATRASPORTIT, OFERTAAUTOMATIKE, VLERALIMITPOROSITUR, PRIORITETI, CMIMULET, kf.IDNIVELCMIMI, IDPERFAQESUESSHITJE,
		IDQENDERKOSTO, IDFUSHATA, ZBRITJEANALITIKE, ZBRITJETOTAL, kf.IDNDERMARJE, VITI, kf.IDPERDORUESI, kf.IDKONFIG, ll2.NRLLOGARI as NRLLOGARIZBRITJE, kz.KODKATEGORIZBRITJE, kz.ZBRITJA,
		nc.PERSHKRIMNIVELCMIMI, kp.KODIKUSHTPAGESE, ash.KODIAGJENTSHITJE, nz.PERSHKRIMNIVELZBRITJE, q.QYTETIEMRI , KF.IDSTATUSDOK, KF.DTKRIJIMI, KF.DTMODIFIKIMI, KF.LICENCA, KF.SWIFT, KF.EMRIBANKA,
		KF.ADRESABANKA, gr1.KODGRUPI AS Grupim1KF, gr2.KODGRUPI AS Grupim2KF, gr3.KODGRUPI AS Grupim3KF, kf.NRTVSH AS NrTVSH, o.KODI AS Objektiva, kf.IDOBJEKTIVAKOSTO IdObjektivaKosto, 
		KF.IDKRIJUESI as IdKrijuesi, T_PERDORUESI.PERDORUESEMRI as Krijuesi,IDNDERMARJEBIJ as IdNdermarjeBij, LLOJPOROSIE as LlojPorosie, KUPON, kf.KOORDINATA.STAsText() AS Koordinata, IDPERFAQESUESSHITJE2,
		ash2.KODIAGJENTSHITJE as KODIAGJENTSHITJE2,KLIENTSPECIFIK, FERMER AS Fermer ,AUTONGARKESE as AutoNgarkese, SHITJEPATVSH as ShitjePaTvsh, PERQINDJEAGJENTI as PerqindjeAgjenti, PERQINDJEAGJENTI2 as PerqindjeAgjenti2,
		PROSPEKT as Prospekt, EMAILPERPAJISJE AS EmailPerPajisje,IDKLIENTFURNITORKRYESOR as IdKlientFurnitorKryesor,kf.Shenime as Shenime, DATELINDJAKF AS DteDatelindjaKF, IDPERFAQESUESSHITJE3 AS IdPerfaqesuesShitje3,
		ash3.KODIAGJENTSHITJE AS KodPerfaqesuesShitje3,PERQINDJEAGJENTI3 AS PerqindjeAgjenti3, IDTVSH , Kf.EMERTIMFATURE, kf.LLOGARITKOMISION,kf.KodIntegrimi, kf.KODIISKSH  AS KodiISKSH,
		kf.MEDOGANE AS MeDogane,kf.TIPIID AS TIPIID,gr1.IDGRUPI AS IDGRUPIM1KF, gr2.IDGRUPI AS IDGRUPIM2KF, gr3.IDGRUPI AS IDGRUPIM3KF
FROM t_klientfurnitor kf 
	INNER JOIN T_LLOGARI ll on kf.IDLLOGARI = ll.IDLLOGARI 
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

WHERE idklientfurnitor = @IDKLIENTFURNITOR and kf.IDNDERMARJE = @IDNDERMARJE  and kf.prospekt <> 1
	and (idklientfurnitor in ( select IDLIDHESE  from  T_LIDHJEAUTORIZIM  where IDAUTORIZIMEKOKA  
          in( select IDAUTORIZIMKOKA  from T_AUTORIZIMTRUPI  where IDPERDORUESI =@IDPERDORUES ) and T_LIDHJEAUTORIZIM.idstatusdok=1 and IDLLOJI 
          in (select idllojbuxheti from T_LLOJBUXHETI  where KODLLOJBUXHETI='KlientFurnitor'))or 
          IDKLIENTFURNITOR not in (select idlidhese from T_LIDHJEAUTORIZIM where IDLLOJI
           in (select idllojbuxheti from T_LLOJBUXHETI  where KODLLOJBUXHETI='KlientFurnitor') and T_LIDHJEAUTORIZIM.idstatusdok=1) )
           
	Set @Err = @@Error
	RETURN @Err
	
END
GO
IF OBJECT_ID(N'dbo.prc_T_KLIENTFURNITOR_ktheKlientFurnitorKodNdermarje') IS NOT NULL DROP PROCEDURE [dbo].[prc_T_KLIENTFURNITOR_ktheKlientFurnitorKodNdermarje];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROCEDURE [dbo].[prc_T_KLIENTFURNITOR_ktheKlientFurnitorKodNdermarje]
(
	@KODI varchar(100),
	@IDNDERMARJE T_FOR_KEY,
	@IDPERDORUES T_FOR_KEY

)
AS
BEGIN

DECLARE @Err Int
		    

SELECT	IDKLIENTFURNITOR, KODKLIENTFURNITOR,ll.NRLLOGARI, kf.IDLLOGARI, LLOJIKF, TITULLIKF, AKTIVITETIKF, EMERTIMIKF, EMERKERKRIMIKF, NIPTKF, QYTETIKF, SHTETIKF, TELKF, FAXKF, CELKF, EMAILKF, 
		WEBPAGEKF, IBANKF, LLOGARIBANKAREKF, AKTIVKF,IDLLOGZBRITJE, IDLLOGARIDYTESORE, IDKUSHTEPAGESE, IDMETODA, MATURIMIKF, IDKATZBRITJE, LIMITPARALAJMERUES, LIMITBLLOKUES, IDKATEGORIKLIENTI,
		KUSHTEDERGIMI, MENYRATRASPORTIT, OFERTAAUTOMATIKE, VLERALIMITPOROSITUR, PRIORITETI, CMIMULET, kf.IDNIVELCMIMI, IDPERFAQESUESSHITJE, IDQENDERKOSTO, IDFUSHATA, ZBRITJEANALITIKE, ZBRITJETOTAL,
		kf.IDNDERMARJE, VITI, kf.IDPERDORUESI, kf.IDKONFIG, ll2.NRLLOGARI as NRLLOGARIZBRITJE, kz.KODKATEGORIZBRITJE, kz.ZBRITJA, nc.PERSHKRIMNIVELCMIMI, kp.KODIKUSHTPAGESE, ash.KODIAGJENTSHITJE,
		nz.PERSHKRIMNIVELZBRITJE, q.QYTETIEMRI, KF.IDSTATUSDOK, KF.DTKRIJIMI, KF.DTMODIFIKIMI, KF.LICENCA, KF.SWIFT, KF.EMRIBANKA, KF.ADRESABANKA, gr1.KODGRUPI AS Grupim1KF, gr2.KODGRUPI AS Grupim2KF,
		gr3.KODGRUPI AS Grupim3KF, kf.NRTVSH AS NrTVSH, o.KODI AS Objektiva, kf.IDOBJEKTIVAKOSTO IdObjektivaKosto, KF.IDKRIJUESI, T_PERDORUESI.PERDORUESEMRI as Krijuesi, IDNDERMARJEBIJ, LLOJPOROSIE,
		KUPON, kf.KOORDINATA.STAsText() AS Koordinata, ash2.KODIAGJENTSHITJE KODIAGJENTSHITJE2, IDPERFAQESUESSHITJE2,KLIENTSPECIFIK, FERMER AS Fermer, AUTONGARKESE as AutoNgarkese,
		SHITJEPATVSH as ShitjePaTvsh, ll3.NRLLOGARI as NRLLOGDYTESOR, kf.PERQINDJEAGJENTI as PerqindjeAgjenti, kf.PERQINDJEAGJENTI2 as PerqindjeAgjenti2, PROSPEKT as Prospekt,
		EMAILPERPAJISJE AS EmailPerPajisje,
		IDKLIENTFURNITORKRYESOR as IdKlientFurnitorKryesor,kf.Shenime as Shenime, DATELINDJAKF AS DteDatelindjaKF,  IDPERFAQESUESSHITJE3 AS IdPerfaqesuesShitje3,ash3.KODIAGJENTSHITJE AS KodPerfaqesuesShitje3,
		PERQINDJEAGJENTI3 AS PerqindjeAgjenti3, IDTVSH ,Kf.EMERTIMFATURE , kf.LLOGARITKOMISION, kf.KodIntegrimi, kf.KODIISKSH AS KodiISKSH,
		kf.MEDOGANE AS MeDogane,kf.TIPIID AS TIPIID,gr1.IDGRUPI AS IDGRUPIM1KF, gr2.IDGRUPI AS IDGRUPIM2KF, gr3.IDGRUPI AS IDGRUPIM3KF
FROM t_klientfurnitor kf 
	INNER JOIN T_LLOGARI ll on kf.IDLLOGARI = ll.IDLLOGARI 
	LEFT OUTER JOIN T_LLOGARI ll2 on kf.IDLLOGZBRITJE = ll2.IDLLOGARI
		LEFT OUTER JOIN T_LLOGARI ll3 on kf.IDLLOGARIDYTESORE = ll3.IDLLOGARI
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

WHERE KODKLIENTFURNITOR=@KODI  and kf.IDNDERMARJE = @IDNDERMARJE  and kf.prospekt <> 1  and kf.IDSTATUSDOK <> 2 -- shtuar kushti per idstatusdok <>2
	and (idklientfurnitor in ( select IDLIDHESE  from  T_LIDHJEAUTORIZIM  where IDAUTORIZIMEKOKA  
          in( select IDAUTORIZIMKOKA  from T_AUTORIZIMTRUPI  where IDPERDORUESI =@IDPERDORUES ) and T_LIDHJEAUTORIZIM.idstatusdok=1 and IDLLOJI 
          in (select idllojbuxheti from T_LLOJBUXHETI  where KODLLOJBUXHETI='KlientFurnitor'))or 
          IDKLIENTFURNITOR not in (select idlidhese from T_LIDHJEAUTORIZIM where IDLLOJI
           in (select idllojbuxheti from T_LLOJBUXHETI  where KODLLOJBUXHETI='KlientFurnitor') and T_LIDHJEAUTORIZIM.idstatusdok=1) )
           
	Set @Err = @@Error
	RETURN @Err
	
END
GO
IF OBJECT_ID(N'dbo.prc_T_KLIENTFURNITOR_ktheKlientFurnitorLikeKodi') IS NOT NULL DROP PROCEDURE [dbo].[prc_T_KLIENTFURNITOR_ktheKlientFurnitorLikeKodi];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROCEDURE [dbo].[prc_T_KLIENTFURNITOR_ktheKlientFurnitorLikeKodi]
(
	@KODKLIENTFURNITOR t_pershkrim,
	@IDNDERMARJE T_FOR_KEY
)
AS
BEGIN

DECLARE @Err Int

SELECT TOP(1) IDKLIENTFURNITOR, KODKLIENTFURNITOR,ll.NRLLOGARI, kf.IDLLOGARI, LLOJIKF, TITULLIKF, AKTIVITETIKF, EMERTIMIKF, EMERKERKRIMIKF, NIPTKF, QYTETIKF, SHTETIKF, TELKF, FAXKF, CELKF, 
				EMAILKF, WEBPAGEKF, IBANKF, LLOGARIBANKAREKF, AKTIVKF,IDLLOGZBRITJE, IDLLOGARIDYTESORE, IDKUSHTEPAGESE, IDMETODA, MATURIMIKF, IDKATZBRITJE, LIMITPARALAJMERUES, LIMITBLLOKUES, IDKATEGORIKLIENTI,
				KUSHTEDERGIMI, MENYRATRASPORTIT, OFERTAAUTOMATIKE, VLERALIMITPOROSITUR, PRIORITETI, CMIMULET, kf.IDNIVELCMIMI, IDPERFAQESUESSHITJE, IDQENDERKOSTO, IDFUSHATA, ZBRITJEANALITIKE, ZBRITJETOTAL,
				kf.IDNDERMARJE, VITI, kf.IDPERDORUESI , kf.IDKONFIG, ll2.NRLLOGARI as NRLLOGARIZBRITJE, kz.KODKATEGORIZBRITJE, kz.ZBRITJA, nc.PERSHKRIMNIVELCMIMI, kp.KODIKUSHTPAGESE, ash.KODIAGJENTSHITJE,
				nz.PERSHKRIMNIVELZBRITJE, q.QYTETIEMRI, KF.IDSTATUSDOK, KF.DTKRIJIMI, KF.DTMODIFIKIMI, KF.LICENCA, KF.SWIFT, KF.EMRIBANKA, KF.ADRESABANKA, gr1.KODGRUPI AS Grupim1KF, gr2.KODGRUPI AS Grupim2KF,
				gr3.KODGRUPI AS Grupim3KF, kf.NRTVSH AS NrTVSH, o.KODI AS Objektiva, kf.IDOBJEKTIVAKOSTO IdObjektivaKosto, KF.IDKRIJUESI, T_PERDORUESI.PERDORUESEMRI as Krijuesi, IDNDERMARJEBIJ, LLOJPOROSIE,
				KUPON, kf.KOORDINATA.STAsText() AS Koordinata
				,IDPERFAQESUESSHITJE2, ash2.KODIAGJENTSHITJE KODIAGJENTSHITJE2,KLIENTSPECIFIK,	FERMER AS Fermer ,AUTONGARKESE as AutoNgarkese ,	SHITJEPATVSH as ShitjePaTvsh,ll3.NRLLOGARI as NRLLOGDYTESOR,
				PERQINDJEAGJENTI as PerqindjeAgjenti, PERQINDJEAGJENTI2 as PerqindjeAgjenti2,PROSPEKT as Prospekt, EMAILPERPAJISJE AS EmailPerPajisje,
				IDKLIENTFURNITORKRYESOR IdKlientFurnitorKryesor,kf.Shenime as Shenime, DATELINDJAKF AS DteDatelindjaKF, IDPERFAQESUESSHITJE3 AS IdPerfaqesuesShitje3,ash3.KODIAGJENTSHITJE AS KodPerfaqesuesShitje3,
				PERQINDJEAGJENTI3 AS PerqindjeAgjenti3,IDTVSH ,Kf.EMERTIMFATURE , kf.LLOGARITKOMISION , kf.KodIntegrimi, kf.KODIISKSH AS KodiISKSH, KF.MEDOGANE AS MeDogane, kf.TIPIID AS TIPIID,gr1.IDGRUPI AS IDGRUPIM1KF, gr2.IDGRUPI AS IDGRUPIM2KF, gr3.IDGRUPI AS IDGRUPIM3KF
FROM t_klientfurnitor kf 
	INNER JOIN T_LLOGARI ll on kf.IDLLOGARI = ll.IDLLOGARI
	LEFT OUTER JOIN T_LLOGARI ll2 on kf.IDLLOGZBRITJE = ll2.IDLLOGARI
	LEFT OUTER JOIN T_LLOGARI ll3 on kf.IDLLOGARIDYTESORE = ll3.IDLLOGARI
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

WHERE KODKLIENTFURNITOR like '%'+ @KODKLIENTFURNITOR+'%' AND kf.IDNDERMARJE = @IDNDERMARJE AND KF.IDSTATUSDOK<>2  and kf.prospekt <>1
                            
	Set @Err = @@Error

	RETURN @Err
	
END
GO
IF OBJECT_ID(N'dbo.prc_T_KLIENTFURNITOR_ktheKlientFurnitorMeAutorizim') IS NOT NULL DROP PROCEDURE [dbo].[prc_T_KLIENTFURNITOR_ktheKlientFurnitorMeAutorizim];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROCEDURE [dbo].[prc_T_KLIENTFURNITOR_ktheKlientFurnitorMeAutorizim]
(
	@KODKLIENTFURNITOR T_pershkrim,
	@IDNDERMARJE T_FOR_KEY,
	@IDPERDORUES T_FOR_KEY
)
AS
BEGIN

DECLARE @Err Int

SELECT IDKLIENTFURNITOR, KODKLIENTFURNITOR,ll.NRLLOGARI, kf.IDLLOGARI, LLOJIKF, TITULLIKF, AKTIVITETIKF, EMERTIMIKF, EMERKERKRIMIKF, NIPTKF, QYTETIKF, SHTETIKF, TELKF, FAXKF, CELKF, EMAILKF,
		WEBPAGEKF, IBANKF, LLOGARIBANKAREKF, AKTIVKF,IDLLOGZBRITJE, IDLLOGARIDYTESORE, IDKUSHTEPAGESE, IDMETODA, MATURIMIKF, IDKATZBRITJE, LIMITPARALAJMERUES, LIMITBLLOKUES, IDKATEGORIKLIENTI,
		KUSHTEDERGIMI, MENYRATRASPORTIT,  OFERTAAUTOMATIKE, VLERALIMITPOROSITUR, PRIORITETI, CMIMULET, kf.IDNIVELCMIMI, IDPERFAQESUESSHITJE, IDQENDERKOSTO, IDFUSHATA, ZBRITJEANALITIKE, ZBRITJETOTAL, 
		kf.IDNDERMARJE, VITI, kf.IDPERDORUESI, kf.IDKONFIG, ll2.NRLLOGARI AS NRLLOGARIZBRITJE, kz.KODKATEGORIZBRITJE, kz.ZBRITJA, nc.PERSHKRIMNIVELCMIMI, kp.KODIKUSHTPAGESE, ash.KODIAGJENTSHITJE,
		nz.PERSHKRIMNIVELZBRITJE, q.QYTETIEMRI, KF.IDSTATUSDOK, KF.DTKRIJIMI, KF.DTMODIFIKIMI, KF.LICENCA, KF.SWIFT, KF.EMRIBANKA, KF.ADRESABANKA, gr1.KODGRUPI AS Grupim1KF, gr2.KODGRUPI AS Grupim2KF,
		gr3.KODGRUPI AS Grupim3KF, kf.NRTVSH AS NrTVSH, o.KODI AS Objektiva, kf.IDOBJEKTIVAKOSTO IdObjektivaKosto, KF.IDKRIJUESI, T_PERDORUESI.PERDORUESEMRI AS Krijuesi, IDNDERMARJEBIJ, LLOJPOROSIE,
		KUPON, kf.KOORDINATA.STAsText() AS Koordinata, IDPERFAQESUESSHITJE2, ash2.KODIAGJENTSHITJE AS KODIAGJENTSHITJE2,KLIENTSPECIFIK, FERMER AS Fermer, AUTONGARKESE AS AutoNgarkese,
		SHITJEPATVSH AS ShitjePaTvsh, ll3.NRLLOGARI AS NRLLOGDYTESOR, PERQINDJEAGJENTI AS PerqindjeAgjenti, PERQINDJEAGJENTI2 AS PerqindjeAgjenti2,PROSPEKT AS Prospekt,
		EMAILPERPAJISJE AS EmailPerPajisje,
		IDKLIENTFURNITORKRYESOR AS IdKlientFurnitorKryesor,kf.Shenime AS Shenime, DATELINDJAKF AS DteDatelindjaKF,IDPERFAQESUESSHITJE3 AS IdPerfaqesuesShitje3,ash3.KODIAGJENTSHITJE AS KodPerfaqesuesShitje3,
		PERQINDJEAGJENTI3 AS PerqindjeAgjenti3, IDTVSH ,Kf.EMERTIMFATURE , kf.LLOGARITKOMISION , kf.KodIntegrimi, kf.KODIISKSH  AS KodiISKSH,
		kf.MEDOGANE AS MeDogane, kf.TIPIID AS TIPIID,gr1.IDGRUPI AS IDGRUPIM1KF, gr2.IDGRUPI AS IDGRUPIM2KF, gr3.IDGRUPI AS IDGRUPIM3KF
FROM T_KLIENTFURNITOR kf 
	INNER JOIN T_LLOGARI ll on kf.IDLLOGARI = ll.IDLLOGARI
	LEFT OUTER JOIN T_LLOGARI ll2 on kf.IDLLOGZBRITJE = ll2.IDLLOGARI
		LEFT OUTER JOIN T_LLOGARI ll3 on kf.IDLLOGARIDYTESORE = ll3.IDLLOGARI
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

WHERE KODKLIENTFURNITOR = @KODKLIENTFURNITOR AND kf.IDNDERMARJE = @IDNDERMARJE  AND KF.IDSTATUSDOK<>2 and kf.prospekt <> 1 and (idklientfurnitor in ( select IDLIDHESE  from  T_LIDHJEAUTORIZIM  where IDAUTORIZIMEKOKA  
          in( select IDAUTORIZIMKOKA  from T_AUTORIZIMTRUPI  where IDPERDORUESI =@IDPERDORUES ) and T_LIDHJEAUTORIZIM.IDSTATUSDOK=1  and IDLLOJI 
          in (select idllojbuxheti from T_LLOJBUXHETI  where KODLLOJBUXHETI='KlientFurnitor'))or 
          IDKLIENTFURNITOR not in (select idlidhese from T_LIDHJEAUTORIZIM where IDLLOJI
           in (select idllojbuxheti from T_LLOJBUXHETI  where KODLLOJBUXHETI='KlientFurnitor') and T_LIDHJEAUTORIZIM.IDSTATUSDOK=1) )
                            
	Set @Err = @@Error

	RETURN @Err
	
END
GO
IF OBJECT_ID(N'dbo.prc_T_KLIENTFURNITOR_ktheKlientFurnitorSipasIdKarte') IS NOT NULL DROP PROCEDURE [dbo].[prc_T_KLIENTFURNITOR_ktheKlientFurnitorSipasIdKarte];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROCEDURE [dbo].[prc_T_KLIENTFURNITOR_ktheKlientFurnitorSipasIdKarte]
(
	@IDKARTA T_FOR_KEY
)
AS
BEGIN

DECLARE @Err Int

SELECT IDKLIENTFURNITOR, KODKLIENTFURNITOR,ll.NRLLOGARI, kf.IDLLOGARI, LLOJIKF, TITULLIKF, AKTIVITETIKF, EMERTIMIKF, EMERKERKRIMIKF, NIPTKF, QYTETIKF, SHTETIKF, TELKF, FAXKF, CELKF, EMAILKF,
		WEBPAGEKF, IBANKF, LLOGARIBANKAREKF, AKTIVKF,IDLLOGZBRITJE, IDLLOGARIDYTESORE, IDKUSHTEPAGESE, IDMETODA, MATURIMIKF, IDKATZBRITJE, LIMITPARALAJMERUES, LIMITBLLOKUES, IDKATEGORIKLIENTI, 
		KUSHTEDERGIMI, MENYRATRASPORTIT, OFERTAAUTOMATIKE, VLERALIMITPOROSITUR, PRIORITETI, CMIMULET, kf.IDNIVELCMIMI, IDPERFAQESUESSHITJE, IDQENDERKOSTO, IDFUSHATA, ZBRITJEANALITIKE, ZBRITJETOTAL,
		kf.IDNDERMARJE, VITI, kf.IDPERDORUESI, kf.IDKONFIG, ll2.NRLLOGARI as NRLLOGARIZBRITJE, kz.KODKATEGORIZBRITJE, kz.ZBRITJA, nc.PERSHKRIMNIVELCMIMI, kp.KODIKUSHTPAGESE, ash.KODIAGJENTSHITJE, 
		nz.PERSHKRIMNIVELZBRITJE, q.QYTETIEMRI, KF.IDSTATUSDOK, KF.DTKRIJIMI, KF.DTMODIFIKIMI, KF.LICENCA, KF.SWIFT, KF.EMRIBANKA, KF.ADRESABANKA, gr1.KODGRUPI AS Grupim1KF, gr2.KODGRUPI AS Grupim2KF, 
		gr3.KODGRUPI AS Grupim3KF, kf.NRTVSH AS NrTVSH, o.KODI AS Objektiva, kf.IDOBJEKTIVAKOSTO IdObjektivaKosto, KF.IDKRIJUESI, T_PERDORUESI.PERDORUESEMRI as Krijuesi, IDNDERMARJEBIJ,
		LLOJPOROSIE, KUPON, kf.KOORDINATA.STAsText() AS Koordinata, ash2.KODIAGJENTSHITJE KODIAGJENTSHITJE2, IDPERFAQESUESSHITJE2,KLIENTSPECIFIK, FERMER AS Fermer, AUTONGARKESE as AutoNgarkese,
		SHITJEPATVSH as ShitjePaTvsh, ll3.NRLLOGARI as NRLLOGDYTESOR, kf.PERQINDJEAGJENTI as PerqindjeAgjenti, kf.PERQINDJEAGJENTI2 as PerqindjeAgjenti2, PROSPEKT as Prospekt,
		EMAILPERPAJISJE AS EmailPerPajisje,IDKLIENTFURNITORKRYESOR as IdKlientFurnitorKryesor,kf.Shenime as Shenime, DATELINDJAKF AS DteDatelindjaKF, IDPERFAQESUESSHITJE3 AS IdPerfaqesuesShitje3,
		ash3.KODIAGJENTSHITJE AS KodPerfaqesuesShitje3,PERQINDJEAGJENTI3 AS PerqindjeAgjenti3, IDTVSH ,Kf.EMERTIMFATURE , kf.LLOGARITKOMISION , kf.KodIntegrimi, kf.KODIISKSH AS KodiISKSH,
		kf.MEDOGANE AS MeDogane, kf.TIPIID AS TIPIID,gr1.IDGRUPI AS IDGRUPIM1KF, gr2.IDGRUPI AS IDGRUPIM2KF, gr3.IDGRUPI AS IDGRUPIM3KF
FROM t_klientfurnitor kf 
JOIN dbo.T_LIDHJEKLIENTKARTA tl ON tl.IDKARTA=@IDKARTA AND kf.IDKLIENTFURNITOR=tl.IDKLIENT
	LEFT JOIN T_LLOGARI ll on kf.IDLLOGARI = ll.IDLLOGARI 
	LEFT OUTER JOIN T_LLOGARI ll2 on kf.IDLLOGZBRITJE = ll2.IDLLOGARI
		LEFT OUTER JOIN T_LLOGARI ll3 on kf.IDLLOGARIDYTESORE = ll3.IDLLOGARI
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

                            
	Set @Err = @@Error

	RETURN @Err
	
END
GO
IF OBJECT_ID(N'dbo.prc_T_KLIENTFURNITOR_ktheKlientFurnitorSipasNdermarjeBij') IS NOT NULL DROP PROCEDURE [dbo].[prc_T_KLIENTFURNITOR_ktheKlientFurnitorSipasNdermarjeBij];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROCEDURE [dbo].[prc_T_KLIENTFURNITOR_ktheKlientFurnitorSipasNdermarjeBij]
(
	@idndermarjebij t_for_key,
	@IDNDERMARJE T_FOR_KEY,
	@llojporosie t_konst
)
AS
BEGIN

DECLARE @Err Int

SELECT IDKLIENTFURNITOR, KODKLIENTFURNITOR,ll.NRLLOGARI, kf.IDLLOGARI, LLOJIKF, TITULLIKF, AKTIVITETIKF, EMERTIMIKF, EMERKERKRIMIKF, NIPTKF, QYTETIKF, SHTETIKF, TELKF, FAXKF, CELKF, EMAILKF,
		WEBPAGEKF, IBANKF, LLOGARIBANKAREKF, AKTIVKF,IDLLOGZBRITJE, IDLLOGARIDYTESORE, IDKUSHTEPAGESE, IDMETODA, MATURIMIKF, IDKATZBRITJE, LIMITPARALAJMERUES, LIMITBLLOKUES, IDKATEGORIKLIENTI, 
		KUSHTEDERGIMI, MENYRATRASPORTIT, OFERTAAUTOMATIKE, VLERALIMITPOROSITUR, PRIORITETI, CMIMULET, kf.IDNIVELCMIMI, IDPERFAQESUESSHITJE, IDQENDERKOSTO, IDFUSHATA, ZBRITJEANALITIKE, ZBRITJETOTAL,
		kf.IDNDERMARJE, VITI, kf.IDPERDORUESI , kf.IDKONFIG,ll2.NRLLOGARI as NRLLOGARIZBRITJE, kz.KODKATEGORIZBRITJE, kz.ZBRITJA, nc.PERSHKRIMNIVELCMIMI, kp.KODIKUSHTPAGESE, ash.KODIAGJENTSHITJE,
		nz.PERSHKRIMNIVELZBRITJE, q.QYTETIEMRI, KF.IDSTATUSDOK, KF.DTKRIJIMI, KF.DTMODIFIKIMI, KF.LICENCA, KF.SWIFT, KF.EMRIBANKA, KF.ADRESABANKA, gr1.KODGRUPI AS Grupim1KF, gr2.KODGRUPI AS Grupim2KF,
		gr3.KODGRUPI AS Grupim3KF, kf.NRTVSH AS NrTVSH, o.KODI AS Objektiva, kf.IDOBJEKTIVAKOSTO IdObjektivaKosto, KF.IDKRIJUESI, T_PERDORUESI.PERDORUESEMRI as Krijuesi, IDNDERMARJEBIJ,
		LLOJPOROSIE, KUPON,ll3.NRLLOGARI AS NrLlogDytesor,  kf.KOORDINATA.STAsText() AS Koordinata, ash2.KODIAGJENTSHITJE KODIAGJENTSHITJE2,  IDPERFAQESUESSHITJE2, KLIENTSPECIFIK, FERMER AS Fermer,
		AUTONGARKESE as AutoNgarkese, SHITJEPATVSH as ShitjePaTvsh, PERQINDJEAGJENTI as PerqindjeAgjenti, PERQINDJEAGJENTI2 as PerqindjeAgjenti2, PROSPEKT as Prospekt, 
		EMAILPERPAJISJE AS EmailPerPajisje,IDKLIENTFURNITORKRYESOR as IdklientFurnitorKryesor,kf.Shenime as Shenime,  DATELINDJAKF AS DteDatelindjaKF,  IDPERFAQESUESSHITJE3 AS IdPerfaqesuesShitje3,
		ash3.KODIAGJENTSHITJE AS KodPerfaqesuesShitje3,PERQINDJEAGJENTI3 AS PerqindjeAgjenti3, IDTVSH ,Kf.EMERTIMFATURE , kf.LLOGARITKOMISION, kf.KodIntegrimi, kf.KODIISKSH AS KodiISKSH,
		kf.MEDOGANE AS MeDogane,kf.TIPIID AS TIPIID,gr1.IDGRUPI AS IDGRUPIM1KF, gr2.IDGRUPI AS IDGRUPIM2KF, gr3.IDGRUPI AS IDGRUPIM3KF
FROM t_klientfurnitor kf 
	INNER JOIN T_LLOGARI ll on kf.IDLLOGARI = ll.IDLLOGARI
	LEFT OUTER JOIN T_LLOGARI ll2 on kf.IDLLOGZBRITJE = ll2.IDLLOGARI
	LEFT OUTER JOIN T_LLOGARI ll3 on kf.IDLLOGARIDYTESORE = ll3.IDLLOGARI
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

WHERE IDNDERMARJEBIJ=@idndermarjebij AND kf.IDNDERMARJE = @IDNDERMARJE AND KF.IDSTATUSDOK<>2 and isnull(llojporosie,0) = @llojporosie and prospekt <>1 AND kf.AKTIVKF=1
                            
	Set @Err = @@Error

	RETURN @Err
	
END
GO
IF OBJECT_ID(N'dbo.prc_T_KLIENTFURNITOR_ktheKlientFurnitorSipasPerqindjes') IS NOT NULL DROP PROCEDURE [dbo].[prc_T_KLIENTFURNITOR_ktheKlientFurnitorSipasPerqindjes];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROCEDURE [dbo].[prc_T_KLIENTFURNITOR_ktheKlientFurnitorSipasPerqindjes]
(
	@IDKF T_AUTO_NUM
)
AS
BEGIN

DECLARE @Err Int

SELECT IDKLIENTFURNITOR, KODKLIENTFURNITOR,ll.NRLLOGARI, kf.IDLLOGARI, LLOJIKF, TITULLIKF, AKTIVITETIKF, EMERTIMIKF, EMERKERKRIMIKF, NIPTKF, QYTETIKF, SHTETIKF, TELKF, FAXKF, CELKF, EMAILKF,
	WEBPAGEKF, IBANKF, LLOGARIBANKAREKF, AKTIVKF,IDLLOGZBRITJE, IDLLOGARIDYTESORE, IDKUSHTEPAGESE, IDMETODA,MATURIMIKF, IDKATZBRITJE, LIMITPARALAJMERUES, LIMITBLLOKUES, IDKATEGORIKLIENTI,
	KUSHTEDERGIMI, MENYRATRASPORTIT, OFERTAAUTOMATIKE, VLERALIMITPOROSITUR, PRIORITETI, CMIMULET, kf.IDNIVELCMIMI, IDPERFAQESUESSHITJE, IDQENDERKOSTO, IDFUSHATA, ZBRITJEANALITIKE, 
	ZBRITJETOTAL, kf.IDNDERMARJE, VITI, kf.IDPERDORUESI, kf.IDKONFIG, ll2.NRLLOGARI as NRLLOGARIZBRITJE, kz.KODKATEGORIZBRITJE, kz.ZBRITJA, nc.PERSHKRIMNIVELCMIMI, kp.KODIKUSHTPAGESE, 
	ash.KODIAGJENTSHITJE, nz.PERSHKRIMNIVELZBRITJE, q.QYTETIEMRI, KF.IDSTATUSDOK, KF.DTKRIJIMI, KF.DTMODIFIKIMI, KF.LICENCA, KF.SWIFT, KF.EMRIBANKA, KF.ADRESABANKA, gr1.KODGRUPI AS Grupim1KF, 
	gr2.KODGRUPI AS Grupim2KF, gr3.KODGRUPI AS Grupim3KF, kf.NRTVSH AS NrTVSH, o.KODI AS Objektiva, kf.IDOBJEKTIVAKOSTO IdObjektivaKosto, KF.IDKRIJUESI, T_PERDORUESI.PERDORUESEMRI as Krijuesi,
	IDNDERMARJEBIJ, LLOJPOROSIE, KUPON, kf.KOORDINATA.STAsText() AS Koordinata, ash2.KODIAGJENTSHITJE KODIAGJENTSHITJE2, IDPERFAQESUESSHITJE2,KLIENTSPECIFIK, FERMER AS Fermer, 
	AUTONGARKESE as AutoNgarkese, SHITJEPATVSH as ShitjePaTvsh, ll3.NRLLOGARI as NRLLOGDYTESOR,
	ISNULL(kf.PERQINDJEAGJENTI, ash.PERQINDJEAGJENTSHITJE) as PerqindjeAgjenti, ISNULL(kf.PERQINDJEAGJENTI2, ash2.PERQINDJEAGJENTSHITJE) as PerqindjeAgjenti2, PROSPEKT as Prospekt, 
	EMAILPERPAJISJE AS EmailPerPajisje,IDKLIENTFURNITORKRYESOR as IdKlientFurnitorKryesor,kf.Shenime as Shenime,DATELINDJAKF as DteDatelindjaKF, IDPERFAQESUESSHITJE3 AS IdPerfaqesuesShitje3, 
	ash3.KODIAGJENTSHITJE AS KodPerfaqesuesShitje3, ISNULL(kf.PERQINDJEAGJENTI3, ash3.PERQINDJEAGJENTSHITJE) AS PerqindjeAgjenti3, IDTVSH ,Kf.EMERTIMFATURE , kf.LLOGARITKOMISION, kf.KodIntegrimi,
	kf.KODIISKSH AS KodiISKSH, kf.MEDOGANE AS MeDogane,kf.TIPIID AS TIPIID,gr1.IDGRUPI AS IDGRUPIM1KF, gr2.IDGRUPI AS IDGRUPIM2KF, gr3.IDGRUPI AS IDGRUPIM3KF
FROM t_klientfurnitor kf 
	LEFT JOIN T_LLOGARI ll on kf.IDLLOGARI = ll.IDLLOGARI 
	LEFT OUTER JOIN T_LLOGARI ll2 on kf.IDLLOGZBRITJE = ll2.IDLLOGARI
	LEFT OUTER JOIN T_LLOGARI ll3 on kf.IDLLOGARIDYTESORE = ll3.IDLLOGARI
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
WHERE IDKLIENTFURNITOR = @IDKF
                            
	Set @Err = @@Error

	RETURN @Err
	
END
GO
IF OBJECT_ID(N'dbo.prc_T_KLIENTFURNITOR_ktheKlientFurnitorVartesIDMeAutorizim') IS NOT NULL DROP PROCEDURE [dbo].[prc_T_KLIENTFURNITOR_ktheKlientFurnitorVartesIDMeAutorizim];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE procedure[dbo].[prc_T_KLIENTFURNITOR_ktheKlientFurnitorVartesIDMeAutorizim]
(
	@IDKLIENTFURNITOR T_AUTO_NUM,
	@IDNDERMARJE T_FOR_KEY,
	@IDPERDORUES T_FOR_KEY,
	@KFKRYESOR T_FOR_KEY
)
AS
BEGIN

DECLARE @Err Int
		    
SELECT IDKLIENTFURNITOR as IdKlientFurnitor, KODKLIENTFURNITOR as KodKlientFurnitor, ll.NRLLOGARI as NrLlogKlientFurnitor, kf.IDLLOGARI as IdLlogari, LLOJIKF, TITULLIKF, AKTIVITETIKF,
	EMERTIMIKF, EMERKERKRIMIKF, NIPTKF, QYTETIKF, SHTETIKF, TELKF, FAXKF, CELKF, EMAILKF, WEBPAGEKF, IBANKF, LLOGARIBANKAREKF, AKTIVKF,IDLLOGZBRITJE, IDLLOGARIDYTESORE, IDKUSHTEPAGESE,
	IDMETODA, MATURIMIKF, IDKATZBRITJE, LIMITPARALAJMERUES, LIMITBLLOKUES, IDKATEGORIKLIENTI, KUSHTEDERGIMI, MENYRATRASPORTIT, OFERTAAUTOMATIKE, VLERALIMITPOROSITUR, PRIORITETI, CMIMULET, 
	kf.IDNIVELCMIMI, IDPERFAQESUESSHITJE, IDQENDERKOSTO, IDFUSHATA, ZBRITJEANALITIKE, ZBRITJETOTAL, kf.IDNDERMARJE, VITI, kf.IDPERDORUESI, kf.IDKONFIG, ll2.NRLLOGARI as NRLLOGARIZBRITJE,
	kz.KODKATEGORIZBRITJE, kz.ZBRITJA, nc.PERSHKRIMNIVELCMIMI, kp.KODIKUSHTPAGESE, ash.KODIAGJENTSHITJE, nz.PERSHKRIMNIVELZBRITJE, q.QYTETIEMRI , KF.IDSTATUSDOK, KF.DTKRIJIMI, KF.DTMODIFIKIMI,
	KF.LICENCA, KF.SWIFT, KF.EMRIBANKA, KF.ADRESABANKA, gr1.KODGRUPI AS Grupim1KF, gr2.KODGRUPI AS Grupim2KF, gr3.KODGRUPI AS Grupim3KF, kf.NRTVSH AS NrTVSH, o.KODI AS Objektiva, 
	kf.IDOBJEKTIVAKOSTO IdObjektivaKosto, KF.IDKRIJUESI as IdKrijuesi, T_PERDORUESI.PERDORUESEMRI as Krijuesi,IDNDERMARJEBIJ as IdNdermarjeBij, LLOJPOROSIE as LlojPorosie, KUPON,
	kf.KOORDINATA.STAsText() AS Koordinata, IDPERFAQESUESSHITJE2, ash2.KODIAGJENTSHITJE as KODIAGJENTSHITJE2,KLIENTSPECIFIK, FERMER AS Fermer ,AUTONGARKESE as AutoNgarkese, 
	SHITJEPATVSH as ShitjePaTvsh, PERQINDJEAGJENTI as PerqindjeAgjenti, PERQINDJEAGJENTI2 as PerqindjeAgjenti2, PROSPEKT as Prospekt, EMAILPERPAJISJE AS EmailPerPajisje,
	IDKLIENTFURNITORKRYESOR as IdKlientFurnitorKryesor,kf.Shenime as Shenime, DATELINDJAKF AS DteDatelindjaKF, IDPERFAQESUESSHITJE3 AS IdPerfaqesuesShitje3,
	ash3.KODIAGJENTSHITJE AS KodPerfaqesuesShitje3,PERQINDJEAGJENTI3 AS PerqindjeAgjenti3,IDTVSH ,Kf.EMERTIMFATURE , kf.LLOGARITKOMISION,kf.KodIntegrimi,gr1.IDGRUPI AS IDGRUPIM1KF, gr2.IDGRUPI AS IDGRUPIM2KF, gr3.IDGRUPI AS IDGRUPIM3KF
FROM t_klientfurnitor kf 
	INNER JOIN T_LLOGARI ll on kf.IDLLOGARI = ll.IDLLOGARI 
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

WHERE idklientfurnitor = @IDKLIENTFURNITOR and kf.IDNDERMARJE = @IDNDERMARJE  and kf.prospekt <> 1
	and (idklientfurnitor in ( select IDLIDHESE  from  T_LIDHJEAUTORIZIM  where IDAUTORIZIMEKOKA  
          in( select IDAUTORIZIMKOKA  from T_AUTORIZIMTRUPI  where IDPERDORUESI =@IDPERDORUES ) and T_LIDHJEAUTORIZIM.idstatusdok=1 and IDLLOJI 
          in (select idllojbuxheti from T_LLOJBUXHETI  where KODLLOJBUXHETI='KlientFurnitor'))or 
          IDKLIENTFURNITOR not in (select idlidhese from T_LIDHJEAUTORIZIM where IDLLOJI
           in (select idllojbuxheti from T_LLOJBUXHETI  where KODLLOJBUXHETI='KlientFurnitor') and T_LIDHJEAUTORIZIM.idstatusdok=1) )
		   and isnull(kf.IDKLIENTFURNITORKRYESOR,0)=(case when @KFKRYESOR=0 then isnull(kf.IDKLIENTFURNITORKRYESOR,0) else @KFKRYESOR end)
           
	Set @Err = @@Error
	RETURN @Err
	
END
GO
IF OBJECT_ID(N'dbo.prc_T_KOKAFORMATIMPORTI_insrestore') IS NOT NULL DROP PROCEDURE [dbo].[prc_T_KOKAFORMATIMPORTI_insrestore];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
create PROCEDURE [dbo].[prc_T_KOKAFORMATIMPORTI_insrestore]
(
	@IDKOKA T_AUTO_NUM = NULL output,
	@KODI T_PERSHKRIM,
	@PERSHKRIMI T_PERSHKRIM,
	@IDKATEGORI T_FOR_KEY,
	@IDNDERMARJE T_FOR_KEY,
	@IDPERDORUESI T_FOR_KEY,
	@IDSTATUSDOK T_FOR_KEY,
	@DTKRIJIMI T_DATE,
	@DTMODIFIKIMI T_DATE
)
AS
BEGIN
	DECLARE @Err Int

	INSERT
	INTO T_KOKAFORMATIMPORTI
	
	
	(
		KODI,
		PERSHKRIMI,
		IDKATEGORI,	
		IDNDERMARJE,
		IDPERDORUESI,
		IDSTATUSDOK,
		DTKRIJIMI,
		DTMODIFIKIMI
	)
	VALUES
	(
		@KODI,
		@PERSHKRIMI,
		@IDKATEGORI,	
		@IDNDERMARJE,
		@IDPERDORUESI,
		@IDSTATUSDOK,
		@DTKRIJIMI,
		@DTMODIFIKIMI
	)

	Set @Err = @@Error	
	Set @IDKOKA = @@identity
	RETURN @Err
END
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
IF OBJECT_ID(N'dbo.prc_T_KOKAMAGAZINA_updWTNIC') IS NOT NULL DROP PROCEDURE [dbo].[prc_T_KOKAMAGAZINA_updWTNIC];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROCEDURE  [dbo].[prc_T_KOKAMAGAZINA_updWTNIC]
(
@IDKOKAMAGAZINA T_AUTO_NUM,
@WTNIC varchar(100),
@IDNDERMARJE T_FOR_KEY
)
As
BEGIN
	DECLARE @Err Int

	UPDATE [T_KOKAMAGAZINA]
	Set
WTNIC=@WTNIC
	WHERE
IDKOKAMAGAZINA=@IDKOKAMAGAZINA
AND IDNDERM = @IDNDERMARJE

	Set @Err = @@Error

	RETURN @Err
End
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
IF OBJECT_ID(N'dbo.prc_T_KOKASHITJE_eshteKonvertuarMag') IS NOT NULL DROP PROCEDURE [dbo].[prc_T_KOKASHITJE_eshteKonvertuarMag];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROCEDURE [dbo].[prc_T_KOKASHITJE_eshteKonvertuarMag]
(
	@IDNDERMARJE T_FOR_KEY,
	@IDDOK t_for_key
)
AS
BEGIN
	SET NOCOUNT ON
	DECLARE @Err INT

	DECLARE @IDKONFIGAMBJENTIDOK int = (SELECT IDKONFIGAMBJENTE FROM T_KOKASHITJE WHERE IDSHITJEKOKA = @IDDOK)
	DECLARE @ALTERNATIVA varchar(50) = (	SELECT	ta.ALTERNATIVA 
											FROM	T_ALTERNATIVAKUSHTI ta 
													INNER JOIN  T_KUSHTE tk ON tk.IDKUSHT = ta.IDKUSHTI 
													INNER JOIN  T_KUSHTEMPLATE tk2 ON tk2.IDKUSHT = tk.IDKUSHT AND tk2.VLERA = ta.IDALTERNATIVEKUSHTI 
											WHERE	tk.KODI='NK' AND tk2.idkonfigambjente = @IDKONFIGAMBJENTIDOK )

SELECT D.IDSHITJETRUPI,D.SASIA, D.IDNJESIA,E.NJESI1ARTIKULLI, E.KOEFICENTARTIKULLI,E.IDARTIKULLI
INTO #CTE_SHITJE    
FROM T_TRUPISHITJE D
		INNER JOIN T_ARTIKULLI E ON D.IDKODI = E.IDARTIKULLI AND D.IDLLOJVEPRIMI=1
WHERE D.IDSHITJEKOKA = @IDDOK AND E.IDNDERMARJE =@IDNDERMARJE  AND E.KLASA<>3 

SELECT  A.IDTRUPIKONVERTIMFSH  , A.SASIA AS SAS,A.IDNJESIA AS NJES ,A.IDTRUPIMAGAZINA ,  A.IDTRUPIKONVERTIMUD
INTO #CTE_MAGAZINA_KONVERTIMFSH
FROM T_TRUPIMAGAZINA A 
	INNER JOIN  T_KOKAMAGAZINA B			ON A.IDKOKAMAGAZINA = B.IDKOKAMAGAZINA   
	INNER JOIN	T_ARTIKULLI C				ON A.IDARTIKULL = C.IDARTIKULLI AND A.IDLLOJVEPRIMI = 1 
	INNER JOIN	#CTE_SHITJE S				ON S.IDSHITJETRUPI  = A.IDTRUPIKONVERTIMFSH 
	WHERE B.IDNDERM = @IDNDERMARJE AND C.IDNDERMARJE = @IDNDERMARJE AND A.IDTRUPIKONVERTIMUD IS NULL 

SELECT A.IDTRUPIKONVERTIMUSH , A.SASIA AS SAS,A.IDNJESIA AS NJES ,  A.IDTRUPIMAGAZINA , A.IDTRUPIKONVERTIMUD , A.IDTRUPIKONVERTIMFSH
INTO #CTE_MAGAZINA_KONVERTIMUSH
FROM T_TRUPIMAGAZINA A 
	INNER JOIN #CTE_SHITJE S				ON S.IDSHITJETRUPI  = A.IDTRUPIKONVERTIMUSH
	INNER JOIN  T_KOKAMAGAZINA B			ON A.IDKOKAMAGAZINA = B.IDKOKAMAGAZINA   
	INNER JOIN T_ARTIKULLI C				ON A.IDARTIKULL = C.IDARTIKULLI AND A.IDLLOJVEPRIMI = 1 
	WHERE B.IDNDERM = @IDNDERMARJE AND C.IDNDERMARJE = @IDNDERMARJE AND A.IDTRUPIKONVERTIMUD IS NULL 

CREATE TABLE #CTE_KTHIME(IDTRUPIKTHIMI BIGINT ,SASIA FLOAT ,  IDNJESIA BIGINT  )

IF (@ALTERNATIVA = 'Po')
BEGIN
INSERT INTO #CTE_KTHIME 
SELECT t.IDTRUPIKTHIMI,-t.SASIA AS sas,	t.IDNJESIA AS njes
FROM T_TRUPISHITJE  t 
					INNER JOIN  t_kokashitje k		ON k.idshitjekoka=t.idshitjekoka and k.IDSTATUSDOK<>2 
					INNER JOIN T_ARTIKULLI A		ON t.idkodi=A.IDARTIKULLI AND t.IDLLOJVEPRIMI=1 
					INNER JOIN #CTE_SHITJE S		ON  S.IDSHITJETRUPI = T.IDTRUPIKTHIMI
					
	WHERE   k.IDNDERM = @IDNDERMARJE AND A.IDNDERMARJE = @IDNDERMARJE
 
END

	
	SELECT	max(bb.idtrupikonvertimfsh) idtrupikonvertimfsh,max(CASE WHEN IDNJESIA=NJESI1ARTIKULLI THEN SASIA ELSE SASIA*KOEFICENTARTIKULLI END) SASIA,
			bb.IDNJESIA, bb.NJESI1ARTIKULLI, bb.KOEFICENTARTIKULLI, bb.IDARTIKULLI, sum(CASE WHEN njes=NJESI1ARTIKULLI THEN sas ELSE sas*KOEFICENTARTIKULLI END )AS sas,
			njes AS njes
	INTO	#BURIM
	FROM	(
			SELECT	*
			FROM	#CTE_SHITJE  S 
						INNER JOIN  #CTE_MAGAZINA_KONVERTIMFSH M ON S.IDSHITJETRUPI = M.IDTRUPIKONVERTIMFSH AND M.IDTRUPIKONVERTIMUD  IS NULL 					
			UNION
			SELECT	S.* , M.IDTRUPIKONVERTIMUSH , M.SAS , M.NJES , M.IDTRUPIMAGAZINA, M.IDTRUPIKONVERTIMUD

			FROM	#CTE_SHITJE  S 
						INNER JOIN  #CTE_MAGAZINA_KONVERTIMUSH M ON S.IDSHITJETRUPI = M.IDTRUPIKONVERTIMUSH AND M.IDTRUPIKONVERTIMFSH IS NULL 				
			UNION  
			SELECT	S.* , K.* , 	IDTRUPIMAGAZINA=0  , IDTRUPIKONVERTIMUD = 0
			FROM	#CTE_SHITJE  S 
					INNER JOIN  #CTE_KTHIME K ON S.IDSHITJETRUPI = K.IDTRUPIKTHIMI  					
		) AS bb 
	GROUP BY bb.IDSHITJETRUPI, bb.IDNJESIA, bb.NJESI1ARTIKULLI, bb.KOEFICENTARTIKULLI, bb.IDARTIKULLI, njes



SELECT	CASE WHEN GRI.GRINR = 0 THEN 'gri'
				WHEN VERDHE.VERDHENR > 0 THEN 'verdhe'
				WHEN ISNULL(GJELBER.GJELBERNR, 0) = 0 THEN 'gjelber'
				WHEN KUQE.KUQENR > 0 THEN 'kuqe' 
				END   Ngjyra
	FROM	T_KOKASHITJE AS b 
			LEFT JOIN T_NIVELREGJKONVERTO AS k ON b.IDNIVEL =k.IDNIVEL 
			INNER JOIN T_NIVELREGJISTRIMI niv	ON k.IDNIVELKONVERT=niv.IDNIVEL      
			INNER JOIN T_KONFIGAMBJENTE			ON b.IDKONFIGAMBJENTE= T_KONFIGAMBJENTE.IDKONFIGAMBJENTE  
			LEFT OUTER JOIN T_KLIENTFURNITOR	ON b.IDKLIENTFURNITOR =  T_KLIENTFURNITOR.IDKLIENTFURNITOR 
			LEFT OUTER JOIN (
								SELECT @IDDOK  IDSHITJEKOKA , COUNT(*) GRINR FROM #BURIM  
							) AS GRI ON GRI.IDSHITJEKOKA = b.IDSHITJEKOKA

			LEFT OUTER JOIN (	SELECT	@IDDOK IDSHITJEKOKA, COUNT(*) VERDHENR  --IDSHITJEKOKA, idtrupikonvertimFsh
								FROM	
								(
									SELECT	t.idtrupikonvertimFsh 
									FROM	#BURIM  AS t
									GROUP BY t.idtrupikonvertimFsh, t.SASIA, t.IDNJESIA, t.NJESI1ARTIKULLI, t.KOEFICENTARTIKULLI, t.IDARTIKULLI
									HAVING	(ROUND(ISNULL(t.SASIA, 0) - SUM(isnull(t.SAS,0)), 8) > 0 AND ISNULL(t.SASIA, 0) >= 0) 
											OR (ROUND(ISNULL(t.SASIA, 0)-SUM(isnull(t.SAS,0)), 8) < 0 AND ISNULL(t.SASIA, 0) < 0)
								)AS a
							) AS VERDHE ON VERDHE.IDSHITJEKOKA = b.IDSHITJEKOKA

			LEFT OUTER JOIN (	SELECT	@IDDOK IDSHITJEKOKA, count(*) GJELBERNR --IDSHITJEKOKA, idtrupikonvertimFsh
								FROM	
								(	
									SELECT	t.idtrupikonvertimFsh 
									FROM	#BURIM AS t
									GROUP BY t.idtrupikonvertimFsh, t.SASIA, t.IDNJESIA, t.NJESI1ARTIKULLI, t.KOEFICENTARTIKULLI, t.IDARTIKULLI
									HAVING ROUND(ISNULL(t.SASIA, 0) - SUM(isnull(t.SAS,0)), 8) <> 0
								)AS a
							)AS GJELBER ON GJELBER.IDSHITJEKOKA = b.IDSHITJEKOKA
		
			LEFT OUTER JOIN (	SELECT  @IDDOK IDSHITJEKOKA,count(*) KUQENR--, idtrupikonvertimFsh
								FROM 
								(	
									SELECT	t.idtrupikonvertimFsh 
									FROM	#BURIM AS t
									GROUP BY t.idtrupikonvertimFsh, t.SASIA, t.IDNJESIA, t.NJESI1ARTIKULLI, t.KOEFICENTARTIKULLI, t.IDARTIKULLI 
									HAVING (ROUND(ISNULL(t.SASIA, 0) - SUM(isnull(t.SAS,0)), 8) < 0 AND ISNULL(t.SASIA, 0) >= 0) 
											OR (ROUND(ISNULL(t.SASIA, 0) - SUM(isnull(t.SAS,0)), 8) > 0 AND ISNULL(t.SASIA, 0) < 0) 
								) AS a
							) AS KUQE ON KUQE.IDSHITJEKOKA = b.IDSHITJEKOKA

		WHERE b.IDNDERM = @IDNDERMARJE  AND b.IDSHITJEKOKA = @IDDOK and niv.IDKATDOK=6
		SET @Err = @@Error


			 
DROP TABLE #CTE_SHITJE
DROP TABLE #CTE_MAGAZINA_KONVERTIMFSH
DROP TABLE #CTE_MAGAZINA_KONVERTIMUSH
DROP TABLE #CTE_KTHIME
DROP TABLE #BURIM

RETURN @Err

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
IF OBJECT_ID(N'dbo.prc_T_KOKASHITJE_merrKokaShitjeDTPaFatureTatimoreMeFilter') IS NOT NULL DROP PROCEDURE [dbo].[prc_T_KOKASHITJE_merrKokaShitjeDTPaFatureTatimoreMeFilter];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER OFF;
GO

CREATE PROCEDURE [dbo].[prc_T_KOKASHITJE_merrKokaShitjeDTPaFatureTatimoreMeFilter]
(
	@IDPERDORUES    varchar(10),
	@idndermarje    varchar(10),
	@merrTegjitha   varchar(5),
	@idndermarjevit varchar(10),
	@datanga        VARCHAR(30),
	@dataderi        VARCHAR(50),
	@top varchar(10),
	@filter varchar(max) 
)
AS
BEGIN
	DECLARE @Err INT;
	DECLARE @selekti varchar(8000)
	DECLARE @tabelat varchar(max);
	DECLARE @filterbaze varchar(max);
	DECLARE @order varchar(2000);
	DECLARE @query varchar(max);
	DECLARE @topQuery varchar(50)=''

	if(LEN(@top)>0)
		SET @topQuery=' TOP '+@top;
	ELSE 
		SET @topQuery='';
	    

	set @selekti=replicate(cast('	SELECT	'+@topQuery+' [T_KOKASHITJE].IdShitjeKoka, DtMbarimi, T_KOKASHITJE.DTFILLIMI, T_KOKASHITJE.DTFATURE AS DtFature, T_KOKASHITJE.IDNIVEL AS IdNivel, IDTEMPLATE AS IdTemplate,
											IDKONFIGAMBJENTE AS IdKonfigAmbjente, dbo.T_KOKASHITJE.IDKLIENTFURNITOR AS IdKlientFurnitor, EMERTIMIKF AS EmertimiKf, LLOJIKF AS LlojiKf, IDPROJEKT AS IdProjekt,
											NRPROJEKT AS NrProjekt, NRDOK AS NrDok, NRSERIAL AS NrSerial, DTDOK AS DtDok, DTMATURIMI AS DtMaturimi, IDMONEDHA AS IdMonedha, KURSI AS Kursi, IDMENYRETRANSPORT AS IdMenyreTransporti,
											DTTRANSPORTIMI AS DtTransportimi, IDKUSHTDERGIM AS IdKushtDergimi, IDAGJENT AS IdAgjent, IDMENYREPAGESE AS IdMenyrePagese, IDKUSHTPAGESE AS IdKushtPagese, t_kokashitje.ZBRITJE AS Zbritje, 
											TOTALI AS Totali, t_kokashitje.TVSH AS Tvsh, DTREGJISTRIMI AS DtRegjistrimi, T_KOKASHITJE.IDSTATUSDOK AS IdStatusDok, IDNDERM AS IdNdermarrje, IDNDERMVIT AS IdNdermarrjeVit, 	
											IDNIVELGJENERUES AS IdNivelGjenerues, IDKONFIGGJENERUES AS IdKonfigGjenerues, IDGJENERUES AS IdGjenerues, IDDOKNGA AS IdDokNga, T_KOKASHITJE.ADRESAFATURIMIT AS AdresaFaturimit, 
											T_KOKASHITJE.ADRESADERGIMIT AS AdresaDergimit, T_KOKASHITJE.PERSHKRIMI AS Pershkrimi, TOTALIMETVSHMEZBRITJE AS TotaliMeZbritjeMeTVSH, DOGANA AS Dogana,IDDEGEADMINISTRATIVE AS IdDegeAdministrative, 
											IDPIKESHITJEFURNIZIMI AS IdPikeShitjeFurnizimi, NULL AS OFleteKontabel, NULL AS OKokaMagazina, T_KOKASHITJE.dtkrijimi AS DtKrijimi,  T_KOKASHITJE.dtmodifikimi AS DtModifikimi, T_KOKASHITJE.IDPERDORUESI AS IdPerdoruesi, 
											IDRAPORTDESING AS IdRaportDesing, AFATIKOHOR AS AfatKohor, CASH AS Cash, T_KOKASHITJE.STATUSAPROVIMI AS StatusAprovimi,T_KOKASHITJE.IDKRIJUESI AS IdKrijuesi, PERDORUESUSERNAME AS Krijuesi, [T_KOKASHITJE].PERQINDJEAGJENTI AS PerqindjeAgjenti,
											idgrup1 AS IdGrup1, idgrup2 AS IdGrup2, idgrup3 AS IdGrup3,  idtransferimi AS IdTransferimi, idkonfigtransferimi AS IdKonfigTransferimi, STATUSTRANSFERIMI AS StatusTransferimi, 
											EMERKLIENTI EmerKlienti, KONTAKTI Kontakti, kase Kase, t_kokashitje.kupon Kupon, IDAUTOMJETI AS IdAutomjeti, KILOMETRAAUTO AS KilometraAuto, IDAGJENTI2 AS IdAgjenti2, 
											T_KOKASHITJE.PERQINDJEAGJENTI2 AS PerqindjeAgjenti2, IDAGJENTI3 AS IdAgjenti3, t_kokashitje.PERQINDJEAGJENTI3 AS PerqindjeAgjenti3, MARRESI AS Marresi, IDTRANSPORTUES AS IdTransportues, 
											FATUREPERMBLEDHESE AS FaturePermbledhese, SHPENZJOTEZBRITSHME AS ShpenzJoTeZbritshme, IDARKA AS IdArka, DTFATURE AS DtFature, GJENERUAR AS Gjeneruar, MuajRaportimi, IdVitRaportimi, 
											kf.KODKLIENTFURNITOR AS kodKlientFurnitor, T_KOKASHITJE.KOORDINATA.STAsText() AS Koordinata, dbo.T_KOKASHITJE.qytetik AS QytetiK,IDKATEGORISERIALI IdKategoriSeriali,
											ZBRITJENEVLERE AS ZbritjeNeVlere, PERQINDJEZBRITJE AS PerqindjeZbritje, DTKRIJIMIPAJISJE AS DtKrijimiPajisje, T_KOKASHITJE.SHENIME2 Shenime2, 
											KARTAPAPAGESE KartaPaPagese, IDDOKTRANSFERIMNGA IdDokTransferimNga, IDLLOJMARREVESHJE as IdLlojMarreveshje
											,IDMARREVESHJE as IdMarreveshje
											,KERKUARNGA AS KerkuarNga 
											,DATEKERKESE AS DateKerkese
											,CASE
												WHEN	STATUSMARREVESHJE = 1
												THEN	''Aktive''
												WHEN	STATUSMARREVESHJE = 2		
												THEN	''Inaktive''
												WHEN	STATUSMARREVESHJE = 3
												THEN	''Anulluar''
												ELSE	''''
											END AS StatusMarreveshje' AS varchar(max)),1)
											
	SET @tabelat = ' FROM	[T_KOKASHITJE] 
							INNER JOIN	( 
											SELECT	DISTINCT IDSHITJEKOKA
											FROM	(
														SELECT	IDSHITJEKOKA 
														FROM	[T_KOKASHITJE]
																INNER JOIN	(	
																				SELECT	IDLIDHESE  
																				FROM	T_LIDHJEAUTORIZIM			autoL
																						INNER JOIN T_LLOJBUXHETI	llojB	
																							ON autoL.IDLLOJI = llojB.idllojbuxheti
																						INNER JOIN T_AUTORIZIMTRUPI	autoK	
																							ON autoL.IDAUTORIZIMEKOKA = autoK.IDAUTORIZIMKOKA
																				WHERE	llojB.KODLLOJBUXHETI = ''KonfigurimDok'' 
																						AND IDPERDORUESI = ' + @IDPERDORUES + '
																						AND autoL.IDSTATUSDOK = 1 
																			)	eshteAuto 
																	ON  [T_KOKASHITJE].IDKONFIGAMBJENTE = eshteAuto.IDLIDHESE
														WHERE	IDNDERM = ' + @idndermarje + ' 
																AND dbo.T_KOKASHITJE.IDNDERMVIT = ' + @idndermarjevit + ' 
																AND dbo.T_KOKASHITJE.DTDOK BETWEEN convert(date,'''+@datanga+''',103) AND convert(date,'''+@dataderi+''',103) 
																AND T_KOKASHITJE.IDSTATUSDOK = 1 
																AND T_KOKASHITJE.KUPON = 0

														UNION ALL
			
														SELECT	IDSHITJEKOKA
														FROM	[T_KOKASHITJE]
																LEFT JOIN	(	
																				SELECT	IDLIDHESE  
																				FROM	T_LIDHJEAUTORIZIM			autoL
																						INNER JOIN T_LLOJBUXHETI	llojB	
																							ON autoL.IDLLOJI = llojB.idllojbuxheti
																				WHERE	llojB.KODLLOJBUXHETI = ''KonfigurimDok'' 
																						AND autoL.IDSTATUSDOK = 1 
																			)	nukEshteAuto 
																	ON  [T_KOKASHITJE].IDKONFIGAMBJENTE = nukEshteAuto.IDLIDHESE
														WHERE	nukEshteAuto.IDLIDHESE IS NULL 
																AND IDNDERM = ' + @idndermarje + '
																AND dbo.T_KOKASHITJE.IDNDERMVIT = ' + @idndermarjevit + '
																AND dbo.T_KOKASHITJE.DTDOK BETWEEN convert(date,'''+@datanga+''',103) AND convert(date,'''+@dataderi+''',103) 
																AND T_KOKASHITJE.IDSTATUSDOK = 1 
																AND T_KOKASHITJE.KUPON = 0
													)	a
										)	autoRiz 
								ON [T_KOKASHITJE].IDSHITJEKOKA = autoRiz.IDSHITJEKOKA
							INNER JOIN	T_NIVELREGJISTRIMI AS n 
								ON T_KOKASHITJE.IDNIVEL = n.IDNIVEL
							INNER JOIN	dbo.T_PERDORUESI 
								ON t_kokashitje.idkrijuesi = dbo.T_PERDORUESI.IDPERDORUES
							LEFT JOIN	dbo.T_KLIENTFURNITOR kf 
								ON dbo.T_KOKASHITJE.IDKLIENTFURNITOR = kf.IDKLIENTFURNITOR
							LEFT JOIN	(	
											SELECT	DISTINCT kon.IDSHITJEKOKA 
											FROM	dbo.T_TRUPISHITJE kon 
													INNER JOIN t_trupishitje t		
														ON t. idtrupikonvertimi=kon.IDSHITJETRUPI  
													INNER JOIN dbo.T_KOKASHITJE k	
														ON t.IDSHITJEKOKA = k.IDSHITJEKOKA 
											WHERE	IDSTATUSDOK <> 2  
													AND idnderm = ' + @idndermarje + '
										)	kon 
								ON kon.IDSHITJEKOKA = [T_KOKASHITJE].IDSHITJEKOKA '
			
	SET @filterbaze= ' 
					WHERE	IDNDERM = ' + @idndermarje + '
							AND dbo.T_KOKASHITJE.IDNDERMVIT = ' + @idndermarjevit + ' 
							AND IDKATDOK = 1 
							AND KASE = 1 
							AND t_kokashitje.KUPON = 0
							AND (
									CASE 
										WHEN	' + @merrTegjitha + ' = 0 
										THEN	dbo.T_KOKASHITJE.IDKRIJUESI 
										ELSE	' + @idperdorues + ' 
									END
								) = ' + @idperdorues + '
							AND T_KOKASHITJE.IDSTATUSDOK = 1
							AND kon.IDSHITJEKOKA IS NULL
							AND KODI = ''USH''
							AND dbo.T_KOKASHITJE.DTDOK BETWEEN convert(date,'''+@datanga+''',103) AND convert(date,'''+@dataderi+''',103)'
         
	SET @order='	ORDER BY dtdok asc, [T_KOKASHITJE].idshitjekoka asc '

	if(len(@filter) > 0)
		SET @filterbaze = @filterbaze + ' AND ';

	PRINT (@selekti + @tabelat + @filterbaze + @filter + @order)
	exec (@selekti + @tabelat + @filterbaze + @filter + @order)

    SET @Err = @@Error;
    RETURN @Err;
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
IF OBJECT_ID(N'dbo.prc_T_KOKASHITJE_merrRegjistrimDokumentashMeFilter') IS NOT NULL DROP PROCEDURE [dbo].[prc_T_KOKASHITJE_merrRegjistrimDokumentashMeFilter];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROCEDURE [dbo].[prc_T_KOKASHITJE_merrRegjistrimDokumentashMeFilter]
(
	@NRDOKFILTER VARCHAR(100),
	@STARTINDEX T_FOR_KEY,
	@ENDINDEX  T_FOR_KEY,
	@IDNDERmarje T_KOD_VAR,
	@DTNGA T_KOD_VAR,
	@DTDERI T_KOD_VAR,
	@KODKONFIGURIMI T_KOD_VAR,
	@IDPERDORUES T_KOD_VAR,
	@KODARTIKULLI T_KOD_VAR,
	@GRUPI T_KOD_VAR,
	@NENGRUPI T_KOD_VAR,
	@KLIENTI T_KOD_VAR
)
AS
BEGIN
	
DECLARE @Err INT
DECLARE @sql VARCHAR(max)
DECLARE @sql2 VARCHAR(max)
SET @sql='
	create table #a ( idurdherporosi int, idshitjekoka int, sasimbetur float);
	insert into #a
		SELECT idurdherporosi, t_trupishitje.IDSHITJEKOKA, round(t_trupishitje.SASIA-SUM (isnull(dbo.T_TRUPIPLANIFIKIM.SASIA,0)),5) 
		FROM dbo.T_TRUPIPLANIFIKIM 
			INNER JOIN dbo.T_KOKAPLANIFIKIM ON dbo.T_TRUPIPLANIFIKIM.IDKOKAPLANIFIKIM = dbo.T_KOKAPLANIFIKIM.IDKOKAPLANIFIKIM  and IDSTATUSDOK<>2 
			right outer JOIN t_trupishitje on T_TRUPIPLANIFIKIM.idurdherporosi=t_trupishitje.IDSHITJETRUPI and idllojveprimi=1
			right outer join t_kokashitje on t_kokashitje.idshitjekoka=t_trupishitje.idshitjekoka 
			RIGHT outer  JOIN dbo.T_ARTIKULLI A ON A.IDARTIKULLI=t_trupishitje.IDKODI  AND a.prodhimmeporosi=1 
		where t_kokashitje.idnderm='+@IDNDERmarje+'   
		GROUP BY t_trupishitje.IDSHITJEKOKA, idurdherporosi,t_trupishitje.SASIA  
		union all

		SELECT idurdherporosi,tt.IDSHITJEKOKA ,CASE WHEN tt.IDNJESIA=tt.NJESI1ARTIKULLI 
													THEN  tt.SASIA * tt.KOEFICIENTI ELSE tt.SASIA*tt.KOEFICENTARTIKULLI * tt.KOEFICIENTI 
												END -SUM (ISNULL( CASE WHEN dbo.T_TRUPIPLANIFIKIM.IDNJESIA=a1.NJESI1ARTIKULLI 
																		THEN dbo.T_TRUPIPLANIFIKIM.SASIA 
																		ELSE dbo.T_TRUPIPLANIFIKIM.SASIA*a1.KOEFICENTARTIKULLI 
																	END ,0)
														 ) sasi 
		FROM dbo.T_TRUPIPLANIFIKIM 
			INNER JOIN dbo.T_ARTIKULLI a1 ON  dbo.T_TRUPIPLANIFIKIM.IDARTIKULLI = a1.IDARTIKULLI 
			INNER JOIN dbo.T_KOKAPLANIFIKIM ON dbo.T_TRUPIPLANIFIKIM.IDKOKAPLANIFIKIM = dbo.T_KOKAPLANIFIKIM.IDKOKAPLANIFIKIM and T_KOKAPLANIFIKIM.IDSTATUSDOK=1  
			RIGHT OUTER  JOIN (select idshitjetrupi,t_trupishitje.IDSHITJEKOKA,a.idartikulli,idnjesia,a.NJESI1ARTIKULLI,SASIA,T_ARTIKULLIPERBERES.KOEFICIENTI,a.KOEFICENTARTIKULLI 
								from t_trupishitje  
									inner join t_kokashitje on t_kokashitje.idshitjekoka=t_trupishitje.idshitjekoka
									inner join T_ARTIKULLIPERBERES on T_ARTIKULLIPERBERES.IDARTIKULLKYESOR=T_TRUPISHITJE.IDKODI and idllojveprimi=1 
									inner  JOIN dbo.T_ARTIKULLI A ON A.IDARTIKULLI=T_ARTIKULLIPERBERES.IDLIDHESEART  AND a.prodhimmeporosi=1 
								where t_kokashitje.idnderm='+@IDNDERmarje+' 
							   ) as tt on T_TRUPIPLANIFIKIM.idurdherporosi=tt.IDSHITJETRUPI and  T_TRUPIPLANIFIKIM.IDARTIKULLI=tt.IDARTIKULLI
		GROUP BY tt.IDSHITJEKOKA, idurdherporosi, tt.SASIA, tt.IDNJESIA,tt.NJESI1ARTIKULLI,tt.KOEFICENTARTIKULLI, tt.KOEFICIENTI
		union all
		
		SELECT idurdherporosi,tt.IDSHITJEKOKA ,CASE WHEN tt.IDNJESIA=tt.NJESI1ARTIKULLI 
													THEN  tt.SASIA * tt.KOEFICIENTI * tt.koef2 
													ELSE tt.SASIA*tt.KOEFICENTARTIKULLI * tt.KOEFICIENTI *tt.koef2 
												END -SUM (ISNULL( CASE WHEN dbo.T_TRUPIPLANIFIKIM.IDNJESIA=a1.NJESI1ARTIKULLI 
																	THEN dbo.T_TRUPIPLANIFIKIM.SASIA 
																	ELSE dbo.T_TRUPIPLANIFIKIM.SASIA*a1.KOEFICENTARTIKULLI 
																  END ,0)
														  ) sasi 
		FROM dbo.T_TRUPIPLANIFIKIM 
			INNER JOIN dbo.T_ARTIKULLI a1 ON  dbo.T_TRUPIPLANIFIKIM.IDARTIKULLI = a1.IDARTIKULLI 
			INNER JOIN dbo.T_KOKAPLANIFIKIM ON dbo.T_TRUPIPLANIFIKIM.IDKOKAPLANIFIKIM = dbo.T_KOKAPLANIFIKIM.IDKOKAPLANIFIKIM and T_KOKAPLANIFIKIM.IDSTATUSDOK=1  
			RIGHT OUTER  JOIN (select idshitjetrupi,t_trupishitje.IDSHITJEKOKA,a.idartikulli,idnjesia,a.NJESI1ARTIKULLI,SASIA,T_ARTIKULLIPERBERES.KOEFICIENTI,a.KOEFICENTARTIKULLI, ap2.KOEFICIENTI as koef2 
							   from t_trupishitje  
								  inner join t_kokashitje on t_kokashitje.idshitjekoka=t_trupishitje.idshitjekoka
								  inner join T_ARTIKULLIPERBERES on T_ARTIKULLIPERBERES.IDARTIKULLKYESOR=T_TRUPISHITJE.IDKODI and idllojveprimi=1 
								  inner join T_ARTIKULLIPERBERES ap2 on ap2.IDARTIKULLKYESOR=T_ARTIKULLIPERBERES.IDLIDHESEART
								  inner  JOIN dbo.T_ARTIKULLI A ON A.IDARTIKULLI=ap2.IDLIDHESEART  AND a.prodhimmeporosi=1  
								where t_kokashitje.idnderm='+@IDNDERmarje+' 
							   ) as tt on T_TRUPIPLANIFIKIM.idurdherporosi=tt.IDSHITJETRUPI and  T_TRUPIPLANIFIKIM.IDARTIKULLI=tt.IDARTIKULLI   

		GROUP BY tt.IDSHITJEKOKA, idurdherporosi, tt.SASIA, tt.IDNJESIA,tt.NJESI1ARTIKULLI,tt.KOEFICENTARTIKULLI, tt.KOEFICIENTI, tt.koef2
		union all
		
		SELECT idurdherporosi,tt.IDSHITJEKOKA ,CASE WHEN tt.IDNJESIA=tt.NJESI1ARTIKULLI 
													THEN  tt.SASIA * tt.KOEFICIENTI * tt.koef2* tt.koef3 
													ELSE tt.SASIA*tt.KOEFICENTARTIKULLI * tt.KOEFICIENTI *tt.koef2*tt.koef3 
												END -SUM (ISNULL( CASE WHEN dbo.T_TRUPIPLANIFIKIM.IDNJESIA=a1.NJESI1ARTIKULLI 
																		THEN dbo.T_TRUPIPLANIFIKIM.SASIA 
																		ELSE dbo.T_TRUPIPLANIFIKIM.SASIA*a1.KOEFICENTARTIKULLI 
																		END ,0)
														  ) sasi 
		FROM dbo.T_TRUPIPLANIFIKIM 
			INNER JOIN dbo.T_ARTIKULLI a1 ON  dbo.T_TRUPIPLANIFIKIM.IDARTIKULLI = a1.IDARTIKULLI 
			INNER JOIN dbo.T_KOKAPLANIFIKIM ON dbo.T_TRUPIPLANIFIKIM.IDKOKAPLANIFIKIM = dbo.T_KOKAPLANIFIKIM.IDKOKAPLANIFIKIM and T_KOKAPLANIFIKIM.IDSTATUSDOK=1  
			RIGHT OUTER  JOIN (select idshitjetrupi,t_trupishitje.IDSHITJEKOKA,a.idartikulli,idnjesia,a.NJESI1ARTIKULLI,SASIA,T_ARTIKULLIPERBERES.KOEFICIENTI,a.KOEFICENTARTIKULLI, ap2.KOEFICIENTI as koef2, ap3.koeficienti as koef3 
								from t_trupishitje   
									inner join t_kokashitje on t_kokashitje.idshitjekoka=t_trupishitje.idshitjekoka
									inner join T_ARTIKULLIPERBERES on T_ARTIKULLIPERBERES.IDARTIKULLKYESOR=T_TRUPISHITJE.IDKODI and idllojveprimi=1 
									inner join T_ARTIKULLIPERBERES ap2 on ap2.IDARTIKULLKYESOR=T_ARTIKULLIPERBERES.IDLIDHESEART
									inner join T_ARTIKULLIPERBERES ap3 on ap3.IDARTIKULLKYESOR=ap2.IDLIDHESEART
									inner  JOIN dbo.T_ARTIKULLI A ON A.IDARTIKULLI=ap3.IDLIDHESEART  AND a.prodhimmeporosi=1  
								where t_kokashitje.idnderm='+@IDNDERmarje+'  
							  ) as tt on T_TRUPIPLANIFIKIM.idurdherporosi=tt.IDSHITJETRUPI and  T_TRUPIPLANIFIKIM.IDARTIKULLI=tt.IDARTIKULLI 
 
 
		GROUP BY tt.IDSHITJEKOKA, idurdherporosi, tt.SASIA, tt.IDNJESIA,tt.NJESI1ARTIKULLI,tt.KOEFICENTARTIKULLI, tt.KOEFICIENTI, tt.koef2, tt.koef3


  SELECT distinct IdDokumenti,NrDokumenti
	FROM ( SELECT DISTINCT b.IDSHITJEKOKA as IdDokumenti, b.IDNIVEL as IdNiveli,b.IDKONFIGAMBJENTE AS IdKonfigAmbjente,
			b.NRDOK as NrDokumenti, b.IDKLIENTFURNITOR as IdKlientFurnitori, KF.EMERTIMIKF AS KodKlientFurnitor, B.PERSHKRIMI  as Pershkrimi,b.IDMONEDHA as IdMonedha,
			b.TOTALIMETVSHMEZBRITJE as Vlefta,  b.IDSTATUSDOK as Status,b.DTDOK as DtDokumenti,
			0 AS VleftaPaLikujduar,B.KURSI AS Kursi,''01/01/1900'' AS DtMaturimi, ''01/01/1900'' AS DtAzhornimi, 0 AS Zbritja, 
			0 AS KursAzhornimi, 0 AS IdKushtPagese,0 AS VleftaLikuiduar, 0 AS VleftaLikuiduarMon, afatikohor as AfatKohor, 
			b.IDKRIJUESI AS IdKrijuesi, dbo.T_PERDORUESI.PERDORUESUSERName AS Krijuesi, CASE WHEN (SELECT COUNT (*) 
																									FROM dbo.T_TRUPIPLANIFIKIM 
																										INNER JOIN dbo.T_KOKAPLANIFIKIM ON dbo.T_TRUPIPLANIFIKIM.IDKOKAPLANIFIKIM = dbo.T_KOKAPLANIFIKIM.IDKOKAPLANIFIKIM  and IDSTATUSDOK<>2 
																										inner JOIN t_trupishitje on T_TRUPIPLANIFIKIM.idurdherporosi=t_trupishitje.IDSHITJETRUPI  
																									WHERE t_trupishitje.IDSHITJEKOKA=b.IDSHITJEKOKA )=0 
																							  THEN ''gri'' 
																							WHEN (select count(*) from (SELECT idurdherporosi from #a where idshitjekoka=b.IDSHITJEKOKA and sasimbetur>0) as a)>0 
																								THEN ''verdhe'' 
																							WHEN isnull((select count(*) from (SELECT idurdherporosi from #a where idshitjekoka=b.IDSHITJEKOKA and sasimbetur<>0) as a),0)=0 
																								THEN ''gjelber''
																							WHEN (select count(*) from (SELECT idurdherporosi from #a where idshitjekoka=b.IDSHITJEKOKA and sasimbetur<0) as a)>0 
																								THEN ''kuqe'' 
																							END Ngjyra'
	 SET @sql2= '																						
			, row_number()over(order by b.IDSHITJEKOKA) as [rn]
   
			FROM [T_KOKASHITJE]  as b 
				INNER JOIN dbo.T_KONFIGAMBJENTE K ON b.IDKONFIGAMBJENTE = K.IDKONFIGAMBJENTE 
				INNER JOIN dbo.T_KLIENTFURNITOR  KF ON KF.IDKLIENTFURNITOR=B.IDKLIENTFURNITOR
				INNER JOIN dbo.T_TRUPISHITJE T ON B.IDSHITJEKOKA=T.IDSHITJEKOKA  
				INNER JOIN dbo.T_ARTIKULLI A ON A.KODARTIKULLI=T.KODI  AND A.IDNDERMARJE='+@IDNDERmarje+'  
				LEFT OUTER JOIN T_ARTIKULLIPERBERES ON T_ARTIKULLIPERBERES.IDARTIKULLKYESOR = A.IDARTIKULLI
				LEFT OUTER JOIN T_ARTIKULLI REC ON T_ARTIKULLIPERBERES.IDLIDHESEART = REC.IDARTIKULLI
				LEFT OUTER JOIN dbo.T_KODIFIKIMARTIKULLI  AS K1 ON A.KODIFIKIMI1ARTIKULLI = K1.IDKODIFIKIMI 
				LEFT OUTER JOIN dbo.T_KODIFIKIMARTIKULLI K2 ON K2.IDKODIFIKIMI=A.KODIFIKIMI2ARTIKULLI
				LEFT OUTER JOIN dbo.T_PERDORUESI ON b.IDKRIJUESI = dbo.T_PERDORUESI.IDPERDORUES
				OUTER APPLY (select AUTORIZUAR  from dbo.eshteIAutorizuar(b.IDKONFIGAMBJENTE, ''KonfigurimDok'','+@IDPERDORUES+'))as autorizim1
				OUTER APPLY (select AUTORIZUAR  from dbo.eshteIAutorizuar(A.IDARTIKULLI, ''Artikulli'','+@IDPERDORUES+')) as autorizim2
			WHERE ((A.PRODHIMMEPOROSI=1) or (A.KLASA=4 and REC.PRODHIMMEPOROSI=1)) AND b.IDNDERM = '+@IDNDERmarje +'	 AND b.IDSTATUSDOK=1 AND B.DTDOK BETWEEN CONVERT(DATE, '''+@DTNGA+''',103) 
				AND CONVERT(DATE,'''+ @DTDERI+''',103)	
				AND T.IDLLOJVEPRIMI=1  
				and b.idkonfigambjente in (select t_konfigambjente.idkonfigambjente 
											from t_konfigambjente 
												inner join t_kushtemplate on t_konfigambjente.idkonfigambjente=t_kushtemplate.idkonfigambjente 
												inner join t_kushte on t_kushte.idkusht=t_kushtemplate.idkusht 
												inner join t_alternativakushti on t_alternativakushti.IDALTERNATIVEKUSHTI=vlera and idkushti=t_kushte.idkusht 
											where t_kushte.kodi=''UPP'' 
											and idndermarje='+@IDNDERmarje +' 
											and alternativa=''Po''
										  )
				and autorizim1.AUTORIZUAR=1 and autorizim2.AUTORIZUAR=1 '
            

IF(@KODARTIKULLI!='')  
	SET @sql2+=        'AND T.KODI =  '''     +  @KODARTIKULLI+''''
IF(@GRUPI!='')
	SET @sql2+=  ' AND K1.KODKODIFIKIMI =  '''+@GRUPI+''''
IF(@NENGRUPI!='')
	SET @sql2+='     AND K2.KODKODIFIKIMI=  '''+@NENGRUPI+''''
IF(@KLIENTI!='')
	SET @sql2+='    AND KF.KODKLIENTFURNITOR =  '''+@KLIENTI+''''
IF(@NRDOKFILTER !='')
	SET @sql2+='     AND B.NRDOK LIKE ''%'+@NRDOKFILTER+'%'''
--IF(@GJITHEDOK=0)  
--	SET @sql2+=        ' AND b.IdKrijuesi =  ' + @IDPERDORUES + ''

SET @sql2+=')
	AS dok  WHERE (Ngjyra=''gri'' OR Ngjyra=''verdhe'')  and dok.[rn] between '+CONVERT(VARCHAR(max),@startIndex)+' and ' +CONVERT(VARCHAR(max),@endIndex)+ '' 

PRINT @sql
PRINT @sql2
EXEC (@sql+@sql2)
	Set @Err = @@Error

	RETURN @Err
END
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
IF OBJECT_ID(N'dbo.prc_T_KOMPONENTELISTPAGESEPUNONJES_merrEDukshmeSipasKoditDheDates') IS NOT NULL DROP PROCEDURE [dbo].[prc_T_KOMPONENTELISTPAGESEPUNONJES_merrEDukshmeSipasKoditDheDates];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROC prc_T_KOMPONENTELISTPAGESEPUNONJES_merrEDukshmeSipasKoditDheDates(
 @IDPUNONJES T_FOR_KEY,
 @KODI VARCHAR(200),
 @DATE T_DATE
)
AS
BEGIN

SELECT top 1 EDUKSHME FROM T_KOMPONENTEPAGE k
JOIN T_KOMPONENTELISTPAGESEPUNONJES klp ON klp.IDKOMPONENTE = k.IDKOMPONENTEPAGE
WHERE KODI = @KODI  AND IDPUNONJES = @IDPUNONJES 
AND klp.DTAKTIVIZIMI <= @DATE
ORDER BY DTAKTIVIZIMI desc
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
IF OBJECT_ID(N'dbo.prc_T_KURSET_merrGjitheKursetShitjes') IS NOT NULL DROP PROCEDURE [dbo].[prc_T_KURSET_merrGjitheKursetShitjes];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROCEDURE [dbo].[prc_T_KURSET_merrGjitheKursetShitjes]
(
	@idNdermarrje T_AUTO_NUM,
	@data T_DATE
)
AS
BEGIN

DECLARE @Err Int

	SELECT   dbo.T_KURSET.IDKURSI,  dbo.T_KURSET.LLOJIKURSIT,dbo.T_KURSET.VLERAKURSIT,dbo.T_KURSET.DATAKURSIT,dbo.T_KURSET.IDMONEDHA,njesia,dbo.T_KURSET.PERSHKRIMLLOJKURSI
	FROM	T_KURSET 
			INNER JOIN T_MONEDHA  m on T_KURSET.IDMONEDHA = m.IDMONEDHA
	WHERE DATAKURSIT<= @data
			AND LLOJIKURSIT =1 and m.IDNDERMARJE = @idNdermarrje and m.IDSTATUSDOK = 1
	order by DATAKURSIT desc , IDKURSI desc
	
	Set @Err = @@Error

	RETURN @Err
	
END
GO
IF OBJECT_ID(N'dbo.prc_T_KUSHTEMPLATE_ktheKushtSipasIdKonfigurim') IS NOT NULL DROP PROCEDURE [dbo].[prc_T_KUSHTEMPLATE_ktheKushtSipasIdKonfigurim];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE procedure [dbo].[prc_T_KUSHTEMPLATE_ktheKushtSipasIdKonfigurim]
(
@IDKONFIGURIM T_AUTO_NUM
)
AS
BEGIN

DECLARE @Err Int

	select K.IDKUSHT,  K.KODI, K.PERSHKRIMI, KT.VLERA, KT.IDKUSHTEMPLATE, KT.IDKONFIGAMBJENTE
		from T_KUSHTE AS K left JOIN T_KUSHTEMPLATE AS KT ON K.IDKUSHT = KT.IDKUSHT
		WHERE IDKONFIGAMBJENTE = @IDKONFIGURIM
		ORDER BY   K.IDKUSHT
                            
	Set @Err = @@Error

	RETURN @Err
	
END
GO
IF OBJECT_ID(N'dbo.prc_T_KUSHTEMPLATE_ktheKushtSipasIdKonfigurimDheKodKushti') IS NOT NULL DROP PROCEDURE [dbo].[prc_T_KUSHTEMPLATE_ktheKushtSipasIdKonfigurimDheKodKushti];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE procedure [dbo].[prc_T_KUSHTEMPLATE_ktheKushtSipasIdKonfigurimDheKodKushti]
(
@IDKONFIGURIM T_AUTO_NUM,
@kodkusht T_KOD_VAR
)
AS
BEGIN

DECLARE @Err Int

	SELECT TOP(1) K.IDKUSHT,  K.KODI, K.PERSHKRIMI, KT.VLERA, KT.IDKUSHTEMPLATE, KT.IDKONFIGAMBJENTE
		from T_KUSHTE AS K left JOIN T_KUSHTEMPLATE AS KT ON K.IDKUSHT = KT.IDKUSHT
		WHERE IDKONFIGAMBJENTE = @IDKONFIGURIM AND k.KODI=@kodkusht
		ORDER BY IDKUSHTEMPLATE desc
                            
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
IF OBJECT_ID(N'dbo.prc_T_LLOGARI_merrLlogariSipasIdVe') IS NOT NULL DROP PROCEDURE [dbo].[prc_T_LLOGARI_merrLlogariSipasIdVe];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROCEDURE [dbo].[prc_T_LLOGARI_merrLlogariSipasIdVe]
    (
      @idLlogarish VARCHAR(MAX)
    )
AS
    BEGIN

        DECLARE @Err INT
		DECLARE @IDS AS TABLE( IDLLOGARI INT );
		INSERT INTO @IDS(IDLLOGARI)
		SELECT *
		FROM DBO.SPLIT_STRING( @idLlogarish, ',' );

        SELECT  tp.* ,
                tgp.PERSHKGRUPILLOGARIA_sq,
                tq.PERSHKNENGRUPILLOGARIA_sq,
                tm.MONEDHAKOD ,
                tm.MONEDHAPERSHK ,
                tk1.KODIKPF AS KodiKPF1 ,
                tk2.KODIKPF AS KodiKPF2 ,
                tk3.KODIKPF AS KodiKPF3 ,
                taksa.NORMAPERQINDJE AS PERSHKRIMTAKSA ,
                o.KODI AS Objektiva ,
                COALESCE(q.KODI, sk.KODI) AS Qendra ,
                ks.KODI AS KategoriShpenzimi
        FROM    T_LLOGARI tp
				INNER JOIN @IDS id ON id.IDLLOGARI = tp.IDLLOGARI
                LEFT OUTER JOIN T_GRUPILLOGARIA tgp ON tp.GRUP = tgp.IDGRUPILLOGARIA
                LEFT OUTER JOIN T_NENGRUPILLOGARIA tq ON tp.NENGRUP = tq.IDNENGRUPILLOGARIA
                LEFT OUTER JOIN T_MONEDHA AS tm ON tm.IDMONEDHA = tp.MONEDHA
                LEFT OUTER JOIN T_KPF AS tk1 ON tp.KPF1 = tk1.IDKPF
                LEFT OUTER JOIN T_KPF AS tk2 ON tp.KPF2 = tk2.IDKPF
                LEFT OUTER JOIN T_KPF AS tk3 ON tp.KPF3 = tk3.IDKPF
                LEFT OUTER JOIN T_TAKSAT AS taksa ON taksa.IDTAKSA = tp.NIVEL_TAKSE
                LEFT OUTER JOIN dbo.T_OBJEKTIVAKOSTO o ON o.ID = tp.IDOBJEKTIVAKOSTO
                LEFT OUTER JOIN dbo.T_QENDRAKOSTO q ON q.ID = tp.QENDRA_KOSTOS
                LEFT OUTER JOIN dbo.T_KOKASKEMAQK sk ON sk.IDKOKA = tp.IDSKEMAQENDRAKOSTO
                LEFT OUTER JOIN T_KATEGORISHPENZIMI ks ON ks.ID = tp.IDKATEGORISHPENZIMI
                            
        SET @Err = @@Error

        RETURN @Err
	
    END
GO
IF OBJECT_ID(N'dbo.prc_T_LOGRIVLERESIMINVENTARI_selLastArt') IS NOT NULL DROP PROCEDURE [dbo].[prc_T_LOGRIVLERESIMINVENTARI_selLastArt];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROCEDURE [dbo].[prc_T_LOGRIVLERESIMINVENTARI_selLastArt]
    (
      @IDPERDORUES T_FOR_KEY ,
      @IDNDERMARJE T_FOR_KEY
    )
AS
    BEGIN
        DECLARE @Err INT
        SELECT TOP ( 1 ) ARTFUNDIT
        FROM    [T_LOGRIVLERESIMINVENTARI]
        WHERE   IDPERDORUESI = @IDPERDORUES
                AND IDNDERMARJE = @IDNDERMARJE
        ORDER BY STARTTIME DESC                       
        SET @Err = @@Error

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
IF OBJECT_ID(N'dbo.prc_T_NDERMARRJE_merrNdermarrje_Design') IS NOT NULL DROP PROCEDURE [dbo].[prc_T_NDERMARRJE_merrNdermarrje_Design];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROCEDURE [dbo].[prc_T_NDERMARRJE_merrNdermarrje_Design]
(
  @idDesign varchar(20)
)

AS

BEGIN

 

SELECT DISTINCT T_NDERMARJE.IDNDERMARJE,NDERMARJEKODI,NDERMARJEPERSHK 
FROM T_NDERMARJE 
LEFT JOIN (SELECT IDNDERMARJE FROM T_RAPXDESIGN WHERE IDDESIGN = @IDDESIGN ) AS T_RAPXDESIGN ON T_RAPXDESIGN.IDNDERMARJE = T_NDERMARJE.IDNDERMARJE
WHERE T_NDERMARJE.IDSTATUSDOK = 1 AND  T_RAPXDESIGN.IDNDERMARJE IS NULL

  Order by NDERMARJEKODI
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
IF OBJECT_ID(N'dbo.prc_T_NRAUTOMATIKFUNDIT_kaNumraAutoTeFundit') IS NOT NULL DROP PROCEDURE [dbo].[prc_T_NRAUTOMATIKFUNDIT_kaNumraAutoTeFundit];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROCEDURE [dbo].[prc_T_NRAUTOMATIKFUNDIT_kaNumraAutoTeFundit] (
	@IDNRAUTO T_FOR_KEY 
)	
AS
BEGIN
	select count(*) from T_NRAUTOMATIKFUNDIT where IDNRAUTOM=@IDNRAUTO
END
GO
IF OBJECT_ID(N'dbo.prc_T_OPERATORE_merrEmerDheMbiemerOperatoriSipasKodOperatori') IS NOT NULL DROP PROCEDURE [dbo].[prc_T_OPERATORE_merrEmerDheMbiemerOperatoriSipasKodOperatori];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROCEDURE [dbo].[prc_T_OPERATORE_merrEmerDheMbiemerOperatoriSipasKodOperatori]
(
   @KODI varchar(100),
   @IDNDERMARRJE T_FOR_KEY
)
AS
    Begin
		SELECT IDOPERATOR
		from T_OPERATORE
		where KODI = @KODI 
		AND IDNDERMARRJE = @IDNDERMARRJE
		END;
GO
IF OBJECT_ID(N'dbo.prc_T_OPERATORE_merrIdOperatoriSipasKodOperatori') IS NOT NULL DROP PROCEDURE [dbo].[prc_T_OPERATORE_merrIdOperatoriSipasKodOperatori];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROCEDURE [dbo].[prc_T_OPERATORE_merrIdOperatoriSipasKodOperatori]
(
   @KODI varchar(100),
   @IDNDERMARRJE T_FOR_KEY
)
AS
    Begin
		SELECT IDOPERATOR
		from T_OPERATORE
		where KODI = @KODI 
		AND IDNDERMARRJE = @IDNDERMARRJE AND IDSTATUSDOK=1
		END;
GO
IF OBJECT_ID(N'dbo.prc_T_OPERATORE_sel') IS NOT NULL DROP PROCEDURE [dbo].[prc_T_OPERATORE_sel];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROCEDURE [dbo].[prc_T_OPERATORE_sel]
(
  @IDNDERMARRJE T_FOR_KEY
)
AS
	BEGIN
		DECLARE @Err INT
		SELECT KODI FROM T_OPERATORE where IDSTATUSDOK=1 AND IDNDERMARRJE = @IDNDERMARRJE
	
	 SET @Err = @@Error
	 RETURN @Err
	END
GO
IF OBJECT_ID(N'dbo.prc_T_PASSWORD_HISTORY_merrSipasPerdoruesDhePassword') IS NOT NULL DROP PROCEDURE [dbo].[prc_T_PASSWORD_HISTORY_merrSipasPerdoruesDhePassword];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO

CREATE PROCEDURE [dbo].[prc_T_PASSWORD_HISTORY_merrSipasPerdoruesDhePassword]
(
	@IDPERDORUES T_FOR_KEY, 
	@PASSWORD T_PERSHKRIM
)
AS
BEGIN
	DECLARE @Err INT
	
	SELECT TOP 1 tph.PASSHISTORYID,
	       tph.PERDORUESID,
	       tph.[PASSWORD],
	       tph.DATEKRIJIMI, IDPERDORUESILOGUAR
	FROM   T_PASSWORD_HISTORY tph
	WHERE  tph.[Password] = @PASSWORD
	       AND tph.PERDORUESID = @IDPERDORUES
	ORDER BY
	       tph.DATEKRIJIMI DESC
	
	SET @Err = @@Error
	RETURN @Err
END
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
IF OBJECT_ID(N'dbo.prc_T_PROCESI_merrPershkrimProcesi') IS NOT NULL DROP PROCEDURE [dbo].[prc_T_PROCESI_merrPershkrimProcesi];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROCEDURE [dbo].[prc_T_PROCESI_merrPershkrimProcesi]
(
@KODI T_KOD_VAR
)
AS
    BEGIN
        Select PERSHKRIMI from T_PROCESI WHERE KODI = @KODI;
    END;
GO
IF OBJECT_ID(N'dbo.prc_T_PROCESI_selKodProcesi') IS NOT NULL DROP PROCEDURE [dbo].[prc_T_PROCESI_selKodProcesi];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROCEDURE [dbo].[prc_T_PROCESI_selKodProcesi]
AS
	BEGIN
		DECLARE @Err INT
		SELECT KODI FROM T_PROCESI
	
	 SET @Err = @@Error
	 RETURN @Err
	END
GO
IF OBJECT_ID(N'dbo.prc_T_RAPORTIDESING_merrTeGjithDizajnetSipasRaportit') IS NOT NULL DROP PROCEDURE [dbo].[prc_T_RAPORTIDESING_merrTeGjithDizajnetSipasRaportit];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROCEDURE  [dbo].[prc_T_RAPORTIDESING_merrTeGjithDizajnetSipasRaportit]
(
  @idRaporti varchar(20)
)
AS
BEGIN
SELECT T_RAPORTDESING.*,NULL AS ZGJEDHUR
FROM T_RAPORTDESING
WHERE IDRAPORTI = @idRaporti
ORDER BY PERSHKRIM
END
GO
IF OBJECT_ID(N'dbo.prc_T_RAPXIDESIGN_lidhNdermarrjetMeFormatin_ins') IS NOT NULL DROP PROCEDURE [dbo].[prc_T_RAPXIDESIGN_lidhNdermarrjetMeFormatin_ins];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROCEDURE [dbo].[prc_T_RAPXIDESIGN_lidhNdermarrjetMeFormatin_ins]
(
  @idDesign varchar(max),
  @KodetENdermarrjeve varchar(max)
)
AS
BEGIN
 INSERT INTO T_RAPXDESIGN (IDNDERMARJE,IDDESIGN)
 SELECT splitdata,IDDESIGN=@idDesign from SPLIT_STRING(@KodetENdermarrjeve,',')
 WHERE NOT EXISTS (SELECT IDNDERMARJE,IDDESIGN FROM T_RAPXDESIGN WHERE IDNDERMARJE=splitdata and IDDESIGN=@idDesign )
END
GO
IF OBJECT_ID(N'dbo.prc_T_SERVER_CONNECTIONSTRINGS_selAll') IS NOT NULL DROP PROCEDURE [dbo].[prc_T_SERVER_CONNECTIONSTRINGS_selAll];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROC prc_T_SERVER_CONNECTIONSTRINGS_selAll
AS
     BEGIN
         SELECT ID,
                NAME,
                CONNECTIONSTRING,
                IDLICENCA
         FROM T_SERVER_CONNECTIONSTRINGS;
     END;
GO
IF OBJECT_ID(N'dbo.prc_T_TABELATEMPORARE_del') IS NOT NULL DROP PROCEDURE [dbo].[prc_T_TABELATEMPORARE_del];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE procedure [dbo].[prc_T_TABELATEMPORARE_del]
(
	@TABELAKOKA varchar(max),
	@TABELATRUPI varchar(max),
	@TABELAKOKAHISTORIK varchar(max),
	@TABELATRUPIHISTORIK varchar(max)
)
AS
BEGIN
DECLARE @Err Int
DECLARE @sql varchar(MAX) = @TABELAKOKA + @TABELATRUPI + @TABELAKOKAHISTORIK + @TABELATRUPIHISTORIK
	EXEC(@TABELAKOKA)
	EXEC(@TABELATRUPI)
	EXEC(@TABELAKOKAHISTORIK)
	EXEC(@TABELATRUPIHISTORIK)
	Set @Err = @@Error

	RETURN @Err
	
END
GO
IF OBJECT_ID(N'dbo.prc_T_TIPIEINVOICE_merrPershkrimEINVOICE') IS NOT NULL DROP PROCEDURE [dbo].[prc_T_TIPIEINVOICE_merrPershkrimEINVOICE];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROCEDURE [dbo].[prc_T_TIPIEINVOICE_merrPershkrimEINVOICE]
(
@KODI T_KOD_VAR
)
AS
    BEGIN
        Select PERSHKRIMI from T_TIPIEINVOICE WHERE KODI= @KODI;
    END;
GO
IF OBJECT_ID(N'dbo.prc_T_TIPIEINVOICE_selKodTipiEinvoice') IS NOT NULL DROP PROCEDURE [dbo].[prc_T_TIPIEINVOICE_selKodTipiEinvoice];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE  PROCEDURE [dbo].[prc_T_TIPIEINVOICE_selKodTipiEinvoice]
AS
	BEGIN
		DECLARE @Err INT
		SELECT KODI FROM T_TIPIEINVOICE
	
	 SET @Err = @@Error
	 RETURN @Err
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
IF OBJECT_ID(N'dbo.prc_T_TRUPIMAGAZINA_ktheGjendjeArtikulliSot') IS NOT NULL DROP PROCEDURE [dbo].[prc_T_TRUPIMAGAZINA_ktheGjendjeArtikulliSot];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
CREATE PROCEDURE [dbo].[prc_T_TRUPIMAGAZINA_ktheGjendjeArtikulliSot](
@IDARTIKULLI INT
)
AS
BEGIN

DECLARE @Err INT 

SELECT TOP 1 1 FROM
(
	SELECT T_ARTIKULLI.IDARTIKULLI, T_TRUPIMAGAZINA.IDMAG, T_NDERMARJE.IDNDERMARJE,
		   SUM(CASE WHEN IDLLOJDOKUMENTIMAGAZINE = 1 THEN sasia * KOEFICENTI ELSE -(sasia * koeficenti) END) sasi
	FROM T_ARTIKULLI
		 INNER JOIN T_TRUPIMAGAZINA ON T_ARTIKULLI.IDARTIKULLI = T_TRUPIMAGAZINA.IDARTIKULL
		 INNER JOIN T_KOKAMAGAZINA ON T_KOKAMAGAZINA.IDKOKAMAGAZINA = T_TRUPIMAGAZINA.IDKOKAMAGAZINA
		 INNER JOIN T_NDERMARJE ON T_NDERMARJE.IDNDERMARJE = T_ARTIKULLI.IDNDERMARJE
	
		 LEFT OUTER JOIN T_KUSHTEMPLATE ON T_KUSHTEMPLATE.IDKONFIGAMBJENTE = T_KOKAMAGAZINA.IDKONFIGAMBJENTE
		 LEFT OUTER JOIN T_KUSHTE ON T_KUSHTE.IDKUSHT = T_KUSHTEMPLATE.IDKUSHT
		 LEFT OUTER JOIN T_ALTERNATIVAKUSHTI ON T_ALTERNATIVAKUSHTI.IDALTERNATIVEKUSHTI = T_KUSHTEMPLATE.VLERA
	WHERE T_KUSHTE.KODI = 'PM' AND T_ALTERNATIVAKUSHTI.ALTERNATIVA = 'Po' AND T_ARTIKULLI.IDSTATUSDOK = 1 AND T_KOKAMAGAZINA.IDSTATUSDOK = 1 AND T_TRUPIMAGAZINA.IDSTATUSDOK = 1
			AND IDARTIKULL = @IDARTIKULLI AND T_KOKAMAGAZINA.DTDOK <= GETDATE()
	GROUP BY T_ARTIKULLI.IDARTIKULLI, T_TRUPIMAGAZINA.IDMAG, T_NDERMARJE.IDNDERMARJE
	HAVING SUM(CASE WHEN IDLLOJDOKUMENTIMAGAZINE = 1 THEN sasia * KOEFICENTI ELSE-(sasia * koeficenti) END) <> 0
) AS GJENDJE

SET @Err = @@Error
RETURN @Err

END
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
IF OBJECT_ID(N'dbo.prc_integrim_merrpunesimetepamaresipasidcard') IS NOT NULL DROP PROCEDURE [dbo].[prc_integrim_merrpunesimetepamaresipasidcard];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[prc_Integrim_merrPunesimeTePamareSipasIDCard] 
(
@idcard t_kod_var)
AS
BEGIN

SELECT    id, idcard, appointment_type, position_code, position_name, position_status, force_code, force_name, unit, unit_name, sector_code, sector_name, start_date, 
                         end_date, modified_datetime, statusWebi
from t_temp_Punesim 
where statusWebi=0 and idcard=@idcard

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
