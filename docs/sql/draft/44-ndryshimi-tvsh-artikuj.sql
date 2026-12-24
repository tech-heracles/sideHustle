/*
  DRAFT 44 (2026-12-24): ndryshimi ne mase i nivelit te TVSH-se te artikujve (NdryshimTvsh.aspx, DbCore/DbInventari/NdryshimTvsh.cs).
  Ruhen vlerat e vjetra, qe "Kthe mbrapsht ndryshimin e fundit" t'i vendose perseri:
  - T_ARTIKUJ_NDRYSHIMTVSH: nje rresht per cdo ndryshim (nivelet, menyra e cmimit, kush dhe kur, kur u kthye mbrapsht);
    MENYRA: P = cmimi pa TVSH mbetet, M = cmimi me TVSH mbetet;
  - T_ARTIKUJ_NDRYSHIMTVSH_TRUPI: niveli i vjeter i cdo artikulli (NULL = niveli i ndermarrjes);
  - T_ARTIKUJ_NDRYSHIMTVSH_CMIMI: cmimet e ndryshuara, te vjetrat dhe te rejat.
  Rollback: 44-rollback-ndryshimi-tvsh-artikuj.sql
  Run: avec-db-upgrade.ps1 (manifest draft-44) ose sqlcmd -S localhost\HERACLES -d DRAFT -E -C -b -f 65001 -i 44-ndryshimi-tvsh-artikuj.sql
*/
SET XACT_ABORT ON;
SET NOCOUNT ON;

IF OBJECT_ID('dbo.T_ARTIKUJ_NDRYSHIMTVSH', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.T_ARTIKUJ_NDRYSHIMTVSH (
        ID                  int IDENTITY(1,1) NOT NULL CONSTRAINT PK_T_ARTIKUJ_NDRYSHIMTVSH PRIMARY KEY,
        IDNDERMARJE         numeric(18,0) NOT NULL,
        IDTVSHNGA           numeric(18,0) NOT NULL,
        IDTVSHNE            numeric(18,0) NOT NULL,
        NORMANGA            decimal(18,10) NOT NULL,
        NORMANE             decimal(18,10) NOT NULL,
        MENYRA              char(1) NOT NULL CONSTRAINT CK_T_ARTIKUJ_NDRYSHIMTVSH_M CHECK (MENYRA IN ('P', 'M')),
        NRARTIKUJ           int NOT NULL,
        NRCMIME             int NOT NULL,
        IDPERDORUESI        numeric(18,0) NULL,
        DTKRIJIMI           datetime NOT NULL CONSTRAINT DF_T_ARTIKUJ_NDRYSHIMTVSH_DT DEFAULT (GETDATE()),
        DTKTHIMI            datetime NULL,
        IDPERDORUESIKTHIMI  numeric(18,0) NULL,
        NRKTHYER            int NULL
    );
    CREATE INDEX IX_T_ARTIKUJ_NDRYSHIMTVSH_ND ON dbo.T_ARTIKUJ_NDRYSHIMTVSH (IDNDERMARJE, ID);
END
GO

IF OBJECT_ID('dbo.T_ARTIKUJ_NDRYSHIMTVSH_TRUPI', 'U') IS NULL
    CREATE TABLE dbo.T_ARTIKUJ_NDRYSHIMTVSH_TRUPI (
        IDNDRYSHIMI         int NOT NULL,
        IDARTIKULLI         numeric(18,0) NOT NULL,
        IDTVSHVJETER        numeric(18,0) NULL,
        CONSTRAINT PK_T_ARTIKUJ_NDRYSHIMTVSH_TRUPI PRIMARY KEY (IDNDRYSHIMI, IDARTIKULLI)
    );
GO

IF OBJECT_ID('dbo.T_ARTIKUJ_NDRYSHIMTVSH_CMIMI', 'U') IS NULL
    CREATE TABLE dbo.T_ARTIKUJ_NDRYSHIMTVSH_CMIMI (
        IDNDRYSHIMI         int NOT NULL,
        IDCMIMARTIKULLI     numeric(18,0) NOT NULL,
        IDARTIKULLI         numeric(18,0) NOT NULL,
        CMIMIVJETER         decimal(18,8) NOT NULL,
        CMIMI2VJETER        decimal(18,8) NOT NULL,
        CMIMIRI             decimal(18,8) NOT NULL,
        CMIMI2RI            decimal(18,8) NOT NULL,
        CONSTRAINT PK_T_ARTIKUJ_NDRYSHIMTVSH_CMIMI PRIMARY KEY (IDNDRYSHIMI, IDCMIMARTIKULLI)
    );
GO
