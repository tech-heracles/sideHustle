/*
  DRAFT 19 (2026-11-30): integrimi i te dhenave baze me Avec Manager (Firebase), shiko AlphaWebCommon/Licencimi/IntegrimiManager.cs.
  - ALLOW_SNAPSHOT_ISOLATION (nese mungon) dhe Change Tracking ne databaze (ruajtja 7 dite) dhe ne 9 tabelat burim: kap cdo shkrim (formular, import, procedura, skript)
    pa trigger-a dhe pa prekur kodin e ruajtjes.
  - T_INTEGRIM_FIREBASE: gjendja per ndermarrje (kompania ne Firebase, versioni i derguar, sync i plote, gabimi i fundit).
  - T_INTEGRIM_FIREBASE_DOK: cfare eshte ne Firebase (kodi, rreshti burim, hash), per te derguar vetem diferencat dhe per te
    fshire dokumentin e vjeter kur ndryshon kodi.
  - T_INTEGRIM_FIREBASE_FSHIRJE + 2 trigger-a vetem per DELETE ne T_CMIMARTIKULLI dhe T_KODBARI: Change Tracking nuk tregon
    artikullin e nje cmimi/barkodi te fshire. Shkruajne vetem per ndermarrjet e integruara.
  Rollback: 19-rollback-integrimi-firebase.sql
  Run: sqlcmd -S localhost\HERACLES -d DRAFT -E -C -b -f 65001 -i 19-integrimi-firebase.sql
*/
SET XACT_ABORT ON;
SET NOCOUNT ON;

-- leximet e integrimit (dhe raportet) punojne me SNAPSHOT
IF (SELECT snapshot_isolation_state FROM sys.databases WHERE database_id = DB_ID()) = 0
BEGIN
    DECLARE @s nvarchar(400) = N'ALTER DATABASE ' + QUOTENAME(DB_NAME()) + N' SET ALLOW_SNAPSHOT_ISOLATION ON;';
    EXEC (@s);
END
GO

IF NOT EXISTS (SELECT 1 FROM sys.change_tracking_databases WHERE database_id = DB_ID())
BEGIN
    DECLARE @sql nvarchar(400) = N'ALTER DATABASE ' + QUOTENAME(DB_NAME()) + N' SET CHANGE_TRACKING = ON (CHANGE_RETENTION = 7 DAYS, AUTO_CLEANUP = ON);';
    EXEC (@sql);
END
GO

DECLARE @t sysname, @sql nvarchar(400);
DECLARE c CURSOR LOCAL FAST_FORWARD FOR
    SELECT n FROM (VALUES ('T_ARTIKULLI'), ('T_CMIMARTIKULLI'), ('T_KODBARI'), ('T_KLIENTFURNITOR'), ('T_NJESIADMINISTRATIVE'),
                          ('T_KODIFIKIMARTIKULLI'), ('T_NIVELCMIMI'), ('T_TAKSAT'), ('T_NJESIARTIKULLI')) v(n);
OPEN c;
FETCH NEXT FROM c INTO @t;
WHILE @@FETCH_STATUS = 0
BEGIN
    IF NOT EXISTS (SELECT 1 FROM sys.change_tracking_tables WHERE object_id = OBJECT_ID(N'dbo.' + @t))
    BEGIN
        SET @sql = N'ALTER TABLE dbo.' + QUOTENAME(@t) + N' ENABLE CHANGE_TRACKING WITH (TRACK_COLUMNS_UPDATED = OFF);';
        EXEC (@sql);
    END
    FETCH NEXT FROM c INTO @t;
END
CLOSE c;
DEALLOCATE c;
GO

IF OBJECT_ID('dbo.T_INTEGRIM_FIREBASE', 'U') IS NULL
    CREATE TABLE dbo.T_INTEGRIM_FIREBASE (
        IDNDERMARJE     numeric(18,0) NOT NULL CONSTRAINT PK_T_INTEGRIM_FIREBASE PRIMARY KEY,
        IDKOMPANIE      nvarchar(200) NOT NULL,          -- companies/{id} ne Firebase
        VERSIONI        bigint NULL,                     -- versioni Change Tracking i derguar
        KERKOHETPLOT    bit NOT NULL CONSTRAINT DF_T_INTEGRIM_FIREBASE_PLOT DEFAULT (1),
        DTSYNCPLOT      datetime NULL,
        DTSYNCFUNDIT    datetime NULL,
        DTKONTROLLPLOT  datetime NULL,
        GABIMI          nvarchar(2000) NULL,
        DTGABIMI        datetime NULL,
        DTKRIJIMI       datetime NOT NULL CONSTRAINT DF_T_INTEGRIM_FIREBASE_DT DEFAULT (GETDATE())
    );
GO

IF OBJECT_ID('dbo.T_INTEGRIM_FIREBASE_DOK', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.T_INTEGRIM_FIREBASE_DOK (
        IDNDERMARJE  numeric(18,0) NOT NULL,
        ENTITETI     varchar(20) NOT NULL,               -- ITEM, CUSTOMER, LOCATION, ITEM_GROUP, ITEM_CATEGORY
        KODI         nvarchar(200) NOT NULL,             -- id e dokumentit (para '/' -> '_')
        IDBURIMI     numeric(18,0) NULL,                 -- IDARTIKULLI / IDKLIENTFURNITOR / IDNJESIADM
        HASH         binary(32) NOT NULL,                -- SHA-256 i te dhenave te derguara
        DTDERGIMI    datetime NOT NULL,
        CONSTRAINT PK_T_INTEGRIM_FIREBASE_DOK PRIMARY KEY (IDNDERMARJE, ENTITETI, KODI)
    );
    CREATE INDEX IX_T_INTEGRIM_FIREBASE_DOK_BURIMI ON dbo.T_INTEGRIM_FIREBASE_DOK (IDNDERMARJE, ENTITETI, IDBURIMI);
END
GO

IF OBJECT_ID('dbo.T_INTEGRIM_FIREBASE_FSHIRJE', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.T_INTEGRIM_FIREBASE_FSHIRJE (
        ID           bigint IDENTITY(1,1) NOT NULL CONSTRAINT PK_T_INTEGRIM_FIREBASE_FSHIRJE PRIMARY KEY,
        IDNDERMARJE  numeric(18,0) NOT NULL,
        IDARTIKULLI  numeric(18,0) NOT NULL
    );
    CREATE INDEX IX_T_INTEGRIM_FIREBASE_FSHIRJE_ND ON dbo.T_INTEGRIM_FIREBASE_FSHIRJE (IDNDERMARJE, ID);
END
GO

CREATE OR ALTER TRIGGER dbo.trg_T_CMIMARTIKULLI_IntegrimFshirje ON dbo.T_CMIMARTIKULLI AFTER DELETE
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

CREATE OR ALTER TRIGGER dbo.trg_T_KODBARI_IntegrimFshirje ON dbo.T_KODBARI AFTER DELETE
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

-- kontroll
SELECT ct_db = (SELECT COUNT(*) FROM sys.change_tracking_databases WHERE database_id = DB_ID()),
       ct_tabela = (SELECT COUNT(*) FROM sys.change_tracking_tables),
       versioni = CHANGE_TRACKING_CURRENT_VERSION();
GO
