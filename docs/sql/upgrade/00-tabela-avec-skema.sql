-- dbo.T_AVEC_SKEMA: versioni i skemes se databazes AVEC = skriptet e docs/sql/upgrade/manifest.json qe jane aplikuar.
-- E krijon tools/db-upgrade/avec-db-upgrade.ps1 (ky skedar). Nje rresht per cdo skript te manifest-it:
--   MENYRA  ekzekutuar = e ekzekutoi upgrade-i; baze = ishte ne databaze para se te ekzistonte tabela (gjetur me prova
--           ose -Baza); kapercyer = nuk vlen per kete databaze (vetem-draft / vetemKopjeDraft); importuar = nga
--           hequr.T_AVEC_UPGRADE (upgrade-i i Fatos Bregut); manual = shenuar me -ShenoSiTeKryer pas nje rregullimi me dore
--   HASH    SHA-256 i skedarit ne momentin e aplikimit (nese skedari ndryshon me vone, upgrade-i paralajmeron)
-- Versioni i skemes = ID e fundit e manifest-it qe ka rresht ketu. Rollback: DROP TABLE dbo.T_AVEC_SKEMA (asgje tjeter nuk varet prej saj).
SET NOCOUNT ON;
IF OBJECT_ID(N'dbo.T_AVEC_SKEMA', N'U') IS NULL
    CREATE TABLE dbo.T_AVEC_SKEMA (
        ID           varchar(50)   NOT NULL CONSTRAINT PK_T_AVEC_SKEMA PRIMARY KEY,
        SKEDARI      nvarchar(260) NOT NULL,
        HASH         char(64)      NULL,
        MENYRA       varchar(20)   NOT NULL CONSTRAINT CK_T_AVEC_SKEMA_MENYRA CHECK (MENYRA IN ('ekzekutuar', 'baze', 'kapercyer', 'importuar', 'manual')),
        DTEKZEKUTIMI datetime2(0)  NOT NULL CONSTRAINT DF_T_AVEC_SKEMA_DT DEFAULT (SYSDATETIME()),
        KOHA_S       int           NULL,
        PERDORUESI   nvarchar(128) NOT NULL CONSTRAINT DF_T_AVEC_SKEMA_PERDORUESI DEFAULT (SUSER_SNAME()),
        KOMPJUTERI   nvarchar(128) NULL CONSTRAINT DF_T_AVEC_SKEMA_KOMPJUTERI DEFAULT (HOST_NAME()),
        PAKETA       nvarchar(100) NULL
    );
