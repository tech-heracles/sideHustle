/*
  DRAFT 20 (2026-11-30): gjendja e integrimit me Avec Manager per cdo entitet (artikuj, kliente, magazina, kategori, grupe):
  sinkronizimi i fundit i suksesshem dhe gabimi i fundit, per faqen IntegrimiAvecManager.aspx.
  Rollback: 20-rollback-integrimi-firebase-entitetet.sql
  Run: sqlcmd -S localhost\HERACLES -d DRAFT -E -C -b -f 65001 -i 20-integrimi-firebase-entitetet.sql
*/
SET XACT_ABORT ON;
SET NOCOUNT ON;

IF OBJECT_ID('dbo.T_INTEGRIM_FIREBASE_ENTITET', 'U') IS NULL
    CREATE TABLE dbo.T_INTEGRIM_FIREBASE_ENTITET (
        IDNDERMARJE  numeric(18,0) NOT NULL,
        ENTITETI     varchar(20) NOT NULL,
        DTSYNC       datetime NULL,          -- sinkronizimi i fundit i suksesshem
        GABIMI       nvarchar(2000) NULL,
        DTGABIMI     datetime NULL,
        CONSTRAINT PK_T_INTEGRIM_FIREBASE_ENTITET PRIMARY KEY (IDNDERMARJE, ENTITETI)
    );
GO
