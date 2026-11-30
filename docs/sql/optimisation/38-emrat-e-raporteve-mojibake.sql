-- 38 - Disa emra raportesh ne T_RAPORTI ishin ruajtur me kodim te prishur (UTF-8 i lexuar si Windows-1252), p.sh.
-- "Libri i shitjeve (KosovÃ«) 2015" dhe ne frengjisht "Le reÃ§u". Ketu zevendesohen vetem ciftet e njohura
-- (Ã« -> ë, Ã‹ -> Ë, Ã§ -> ç, Ã‡ -> Ç). Vlerat e vjetra ruhen ne dbo.T_OPTIMIZIM_38 qe 38-rollback t'i riktheje.
-- I sigurt per t'u ekzekutuar disa here.
SET NOCOUNT ON;
SET XACT_ABORT ON;
GO
IF OBJECT_ID(N'dbo.T_OPTIMIZIM_38', N'U') IS NULL
    CREATE TABLE dbo.T_OPTIMIZIM_38 (IDRAPORTI int NOT NULL PRIMARY KEY, RAPEMRI_sq nvarchar(400) NULL,
                                     RAPEMRI_en nvarchar(400) NULL, RAPEMRI_fr nvarchar(400) NULL);
GO
BEGIN TRAN;
DECLARE @shenja nvarchar(10) = N'%' + NCHAR(195) + N'%';   -- 'Ã'

INSERT INTO dbo.T_OPTIMIZIM_38 (IDRAPORTI, RAPEMRI_sq, RAPEMRI_en, RAPEMRI_fr)
SELECT r.IDRAPORTI, r.RAPEMRI_sq, r.RAPEMRI_en, r.RAPEMRI_fr
FROM dbo.T_RAPORTI r
WHERE (r.RAPEMRI_sq COLLATE Latin1_General_BIN LIKE @shenja OR r.RAPEMRI_en COLLATE Latin1_General_BIN LIKE @shenja
       OR r.RAPEMRI_fr COLLATE Latin1_General_BIN LIKE @shenja)
  AND NOT EXISTS (SELECT 1 FROM dbo.T_OPTIMIZIM_38 o WHERE o.IDRAPORTI = r.IDRAPORTI);

UPDATE r SET
    RAPEMRI_sq = REPLACE(REPLACE(REPLACE(REPLACE(r.RAPEMRI_sq COLLATE Latin1_General_BIN,
                    NCHAR(195) + NCHAR(171), NCHAR(235)), NCHAR(195) + NCHAR(8249), NCHAR(203)),
                    NCHAR(195) + NCHAR(167), NCHAR(231)), NCHAR(195) + NCHAR(8225), NCHAR(199)),
    RAPEMRI_en = REPLACE(REPLACE(REPLACE(REPLACE(r.RAPEMRI_en COLLATE Latin1_General_BIN,
                    NCHAR(195) + NCHAR(171), NCHAR(235)), NCHAR(195) + NCHAR(8249), NCHAR(203)),
                    NCHAR(195) + NCHAR(167), NCHAR(231)), NCHAR(195) + NCHAR(8225), NCHAR(199)),
    RAPEMRI_fr = REPLACE(REPLACE(REPLACE(REPLACE(r.RAPEMRI_fr COLLATE Latin1_General_BIN,
                    NCHAR(195) + NCHAR(171), NCHAR(235)), NCHAR(195) + NCHAR(8249), NCHAR(203)),
                    NCHAR(195) + NCHAR(167), NCHAR(231)), NCHAR(195) + NCHAR(8225), NCHAR(199))
FROM dbo.T_RAPORTI r
WHERE r.RAPEMRI_sq COLLATE Latin1_General_BIN LIKE @shenja OR r.RAPEMRI_en COLLATE Latin1_General_BIN LIKE @shenja
   OR r.RAPEMRI_fr COLLATE Latin1_General_BIN LIKE @shenja;
PRINT CONCAT('38: emra raportesh te korrigjuar: ', @@ROWCOUNT);
COMMIT;
GO
