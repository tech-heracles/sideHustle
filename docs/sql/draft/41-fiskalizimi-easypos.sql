/*
  DRAFT 41 (2026-12-24): fiskalizimi me easyPOS (DbCore/EasyPos), ne vend te fiskalizimit te vjeter me certifikate.
  - T_FISKAL_KONFIGURIMI: per cdo dege administrative mjedisi (dev/prod) dhe token-i i easyPOS, i enkriptuar me DPAPI te serverit
    (ne nje server tjeter token-i vendoset perseri);
  - T_FISKAL_DOKUMENTI: kerkesa e derguar per cdo dokument (docId unik, gjendja, gabimi, IIC/FIC/EIC, linku i QR).
    LLOJI: F fature (IDDOKUMENTI = T_KOKASHITJE.IDSHITJEKOKA), H balanca e hapjes, D depozitim, W terheqje.
    STATUSI: 0 ne pritje, 1 fiskalizuar, 2 refuzuar, 3 fiskalizuar por pret EIC;
  - T_FISKAL_BANKA: kodi SWIFT i bankave qe dalin ne faturen elektronike.
  Rollback: 41-rollback-fiskalizimi-easypos.sql
  Run: avec-db-upgrade.ps1 (manifest draft-41) ose sqlcmd -S localhost\HERACLES -d DRAFT -E -C -b -f 65001 -i 41-fiskalizimi-easypos.sql
*/
SET XACT_ABORT ON;
SET NOCOUNT ON;

IF OBJECT_ID('dbo.T_FISKAL_KONFIGURIMI', 'U') IS NULL
    CREATE TABLE dbo.T_FISKAL_KONFIGURIMI (
        IDDEGEADMINISTRATIVE int NOT NULL CONSTRAINT PK_T_FISKAL_KONFIGURIMI PRIMARY KEY,
        MJEDISI         varchar(4) NOT NULL CONSTRAINT CK_T_FISKAL_KONFIGURIMI_M CHECK (MJEDISI IN ('dev', 'prod')),
        TOKEN           varchar(max) NOT NULL,
        IDPERDORUESI    int NULL,
        DTMODIFIKIMI    datetime NOT NULL CONSTRAINT DF_T_FISKAL_KONFIGURIMI_DT DEFAULT (GETDATE())
    );
GO

IF OBJECT_ID('dbo.T_FISKAL_DOKUMENTI', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.T_FISKAL_DOKUMENTI (
        ID              bigint IDENTITY(1,1) NOT NULL CONSTRAINT PK_T_FISKAL_DOKUMENTI PRIMARY KEY,
        LLOJI           char(1) NOT NULL CONSTRAINT CK_T_FISKAL_DOKUMENTI_L CHECK (LLOJI IN ('F', 'H', 'D', 'W')),
        IDDOKUMENTI     int NOT NULL,
        IDNDERMARJE     int NOT NULL,
        IDDEGE          int NOT NULL,
        MJEDISI         varchar(4) NOT NULL,
        DOCID           varchar(100) NOT NULL,           -- ruhet para dergimit: riprovimi me te njejtin docId nuk fiskalizon dy here
        VEPRIMI         varchar(10) NOT NULL,            -- register / cancel / initiate / deposit / withdraw
        KERKESA         nvarchar(max) NOT NULL,
        STATUSI         tinyint NOT NULL CONSTRAINT DF_T_FISKAL_DOKUMENTI_ST DEFAULT (0),
        IIC             varchar(100) NULL,
        FIC             varchar(100) NULL,
        EIC             varchar(100) NULL,
        NRFISKAL        nvarchar(100) NULL,
        LINKU           nvarchar(1000) NULL,
        GABIMI          nvarchar(2000) NULL,
        PROVA           int NOT NULL CONSTRAINT DF_T_FISKAL_DOKUMENTI_PR DEFAULT (0),
        DTPROVES        datetime NULL CONSTRAINT DF_T_FISKAL_DOKUMENTI_DP DEFAULT (GETDATE()),   -- riprovimi i radhes
        IDPERDORUESI    int NULL,
        DTKRIJIMI       datetime NOT NULL CONSTRAINT DF_T_FISKAL_DOKUMENTI_DT DEFAULT (GETDATE()),
        DTMODIFIKIMI    datetime NULL,
        DTFISKALIZIMI   datetime NULL,
        CONSTRAINT UQ_T_FISKAL_DOKUMENTI_DOK UNIQUE (LLOJI, IDDOKUMENTI),
        CONSTRAINT UQ_T_FISKAL_DOKUMENTI_DOCID UNIQUE (DOCID)
    );
    CREATE INDEX IX_T_FISKAL_DOKUMENTI_RADHA ON dbo.T_FISKAL_DOKUMENTI (STATUSI, DTPROVES);
    CREATE INDEX IX_T_FISKAL_DOKUMENTI_IIC ON dbo.T_FISKAL_DOKUMENTI (IIC);
    CREATE INDEX IX_T_FISKAL_DOKUMENTI_NDERM ON dbo.T_FISKAL_DOKUMENTI (IDNDERMARJE, DTKRIJIMI);
END
GO

IF OBJECT_ID('dbo.T_FISKAL_BANKA', 'U') IS NULL
    CREATE TABLE dbo.T_FISKAL_BANKA (
        IDBANKA         int NOT NULL CONSTRAINT PK_T_FISKAL_BANKA PRIMARY KEY,
        SWIFT           varchar(11) NOT NULL
    );
GO
