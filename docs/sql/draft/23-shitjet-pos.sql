/*
  DRAFT 23 (2026-12-05): shitjet e AVEC POS ne AVEC Accounting (docs/shitjet-pos.md, agjenti AlphaWebCommon/Integrimi/ShitjetPos.cs).
  - T_POS_SHITJE: radha, nje rresht per (kompani POS, dokument, ndermarrje target). Statuset: 0 ne pritje, 1 regjistruar,
    2 me gabim, 3 e anashkaluar, 4 pret mbylljen e dites (permbledhese ditore).
  - T_POS_SHITJE_KURSORI: kursori i terheqjes nga avecSales per kompani POS (ruhet ne te njejtin transaksion me radhen).
  - Vetem ne DRAFT*: normat e TVSH-se 0%, 6%, 10% dhe 21% per ndermarrjen AVEC, si "Nivel 20" (llogarite 4456/4457).
  Rollback: 23-rollback-shitjet-pos.sql
  Run: sqlcmd -S localhost\HERACLES -d DRAFT -E -C -b -f 65001 -i 23-shitjet-pos.sql
*/
SET XACT_ABORT ON;
SET NOCOUNT ON;

IF OBJECT_ID('dbo.T_POS_SHITJE', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.T_POS_SHITJE (
        ID              bigint IDENTITY(1,1) NOT NULL CONSTRAINT PK_T_POS_SHITJE PRIMARY KEY,
        FBCOMPANYID     nvarchar(200) NOT NULL,          -- kompania POS (Firebase)
        DOCID           nvarchar(400) NOT NULL,          -- {buId}_{koleksioni}_{docId}
        NDERMARRJEKODI  nvarchar(50) NOT NULL,           -- ndermarrja target
        SEQ             varchar(40) NULL,
        LLOJI           varchar(10) NOT NULL,            -- sale / return
        MENYRA          varchar(10) NOT NULL,            -- analytic / daily
        DTSHITJES       datetime NOT NULL,               -- ora e Shqiperise
        DITA            date NOT NULL,
        KLIENTI         nvarchar(200) NOT NULL CONSTRAINT DF_T_POS_SHITJE_KL DEFAULT (N''),   -- grupimi ditor: NIPT/kod klienti/bosh
        OPERATORI       nvarchar(200) NOT NULL CONSTRAINT DF_T_POS_SHITJE_OP DEFAULT (N''),
        TOTALI          decimal(18,2) NOT NULL,
        FISKALE         bit NOT NULL,
        NRFISKAL        nvarchar(100) NULL,
        TEDHENAT        nvarchar(max) NOT NULL,          -- data e avecSales (JSON)
        STATUSI         tinyint NOT NULL CONSTRAINT DF_T_POS_SHITJE_ST DEFAULT (0),
        GABIMI          nvarchar(2000) NULL,
        PROVA           int NOT NULL CONSTRAINT DF_T_POS_SHITJE_PR DEFAULT (0),
        DTPROVES        datetime NULL,                   -- riprovimi i radhes (NULL = sa me pare)
        IDKOKASHITJE    numeric(18,0) NULL,              -- FSHmag i krijuar
        NRDOK           nvarchar(50) NULL,
        DTKRIJIMI       datetime NOT NULL CONSTRAINT DF_T_POS_SHITJE_DT DEFAULT (GETDATE()),
        DTREGJISTRIMI   datetime NULL,
        CONSTRAINT UQ_T_POS_SHITJE UNIQUE (FBCOMPANYID, DOCID, NDERMARRJEKODI)
    );
    CREATE INDEX IX_T_POS_SHITJE_STATUSI ON dbo.T_POS_SHITJE (STATUSI, DTPROVES) INCLUDE (FBCOMPANYID, NDERMARRJEKODI);
    CREATE INDEX IX_T_POS_SHITJE_DITA ON dbo.T_POS_SHITJE (NDERMARRJEKODI, DITA);
    CREATE INDEX IX_T_POS_SHITJE_KOKA ON dbo.T_POS_SHITJE (IDKOKASHITJE);
END
GO

IF OBJECT_ID('dbo.T_POS_SHITJE_KURSORI', 'U') IS NULL
    CREATE TABLE dbo.T_POS_SHITJE_KURSORI (
        FBCOMPANYID     nvarchar(200) NOT NULL CONSTRAINT PK_T_POS_SHITJE_KURSORI PRIMARY KEY,
        SEQ             varchar(40) NULL,
        DOCID           nvarchar(400) NULL,
        DTPULL          datetime NULL,                   -- terheqja e fundit e suksesshme
        DTIMPORT        datetime NULL                    -- regjistrimi i fundit i suksesshem
    );
GO

-- Normat e TVSH-se te AVEC POS (A/C 0%, E 6%, D 10%, B 20%, 21% nga 2027) per ndermarrjen AVEC te DRAFT
IF DB_NAME() LIKE 'DRAFT%'
BEGIN
    DECLARE @nd numeric(18,0) = (SELECT TOP (1) IDNDERMARJE FROM dbo.T_NDERMARJE WHERE LTRIM(RTRIM(NDERMARJEKODI)) = 'AVEC' AND IDSTATUSDOK <> 2);
    IF @nd IS NOT NULL
        INSERT dbo.T_TAKSAT (KODI, PERSHKRIMI, NORMAPERQINDJE, IDNDERM, LLOGARID, LLOGARIK, IDLLOJTAKSE, NJESI, IDPERDORUESI, IDKONFIG,
                             IDSTATUSDOK, DTKRIJIMI, AKTIV, LLOGARIDOG, EPERJASHTUAR, APLIKOTVSHNEFLETEDOGANORE, FURNIZIMEZERO, ShitjePaTvshTaksa, TIPIIPERJASHTIMIT)
        SELECT v.KODI, v.PERSHKRIMI, v.N, t.IDNDERM, t.LLOGARID, t.LLOGARIK, t.IDLLOJTAKSE, t.NJESI, t.IDPERDORUESI, t.IDKONFIG,
               1, GETDATE(), 1, t.LLOGARIDOG, t.EPERJASHTUAR, t.APLIKOTVSHNEFLETEDOGANORE, t.FURNIZIMEZERO, t.ShitjePaTvshTaksa, t.TIPIIPERJASHTIMIT
        FROM dbo.T_TAKSAT t
        CROSS JOIN (VALUES ('Nivel 0', 'Nivel tvsh 0%', 0), ('Nivel 6', 'Nivel tvsh 6%', 6), ('Nivel 10', 'Nivel tvsh 10%', 10),
                           ('Nivel 21', 'Nivel tvsh 21%', 21)) v(KODI, PERSHKRIMI, N)
        WHERE t.IDNDERM = @nd AND t.KODI = 'Nivel 20' AND t.IDSTATUSDOK <> 2
          AND NOT EXISTS (SELECT 1 FROM dbo.T_TAKSAT x WHERE x.IDNDERM = @nd AND x.KODI = v.KODI AND x.IDSTATUSDOK <> 2);
END
GO
