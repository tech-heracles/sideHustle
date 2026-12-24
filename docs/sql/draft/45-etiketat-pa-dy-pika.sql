/*
  DRAFT 45 (2026-12-24): etiketat e formularit te dokumentit (Shto_RegjistrimDokumentash: shitje dhe blerje) pa dy pika ne fund.
  Disa ishin "Kasa:", "Fiskalizo:", te tjerat "Klienti", "Numer". Hiqen dy pikat (dhe hapesirat) ne fund ne te tri gjuhet,
  vetem te kontrollet lbl* te konfigurimeve qe perdorin kete faqe (ato qe kane etiketen lblFiskalizo).
  Tekstet e meparshme ruhen ne hequr.T_ETIKETAT_45. Ekzekutimi i dyte nuk ndryshon asgje.
    - kthimi mbrapsht: 45-rollback-etiketat-pa-dy-pika.sql
  Run: avec-db-upgrade.ps1 (manifest draft-45) ose sqlcmd -S localhost\HERACLES -d DRAFT -E -C -b -f 65001 -i 45-etiketat-pa-dy-pika.sql
*/
SET XACT_ABORT ON;
SET NOCOUNT ON;
SET QUOTED_IDENTIFIER ON;

IF SCHEMA_ID('hequr') IS NULL EXEC('CREATE SCHEMA hequr');
IF OBJECT_ID('hequr.T_ETIKETAT_45') IS NOT NULL
BEGIN
    PRINT 'Skripti 45 eshte ekzekutuar tashme ne kete databaze: asgje per te bere.';
    RETURN;
END

BEGIN TRAN;

SELECT CAST(a.IDATRIBUTETRUPI AS numeric(18,0)) AS IDATRIBUTETRUPI, a.VLEREDEFAULT_sq, a.VLEREDEFAULT_en, a.VLEREDEFAULT_fr
INTO hequr.T_ETIKETAT_45
FROM dbo.T_ATRIBUTETRUPI a
JOIN dbo.T_KONTROLLE k ON k.IDKONTROLL = a.IDKONTROLL
WHERE k.KODKONTROLL LIKE 'lbl%'
  AND (RTRIM(a.VLEREDEFAULT_sq) LIKE '%:' OR RTRIM(a.VLEREDEFAULT_en) LIKE '%:' OR RTRIM(a.VLEREDEFAULT_fr) LIKE '%:')
  AND EXISTS (SELECT 1 FROM dbo.T_ATRIBUTETRUPI f JOIN dbo.T_KONTROLLE fk ON fk.IDKONTROLL = f.IDKONTROLL
              WHERE fk.KODKONTROLL = 'lblFiskalizo' AND f.IDKONFIGAMBJENTE = a.IDKONFIGAMBJENTE);

UPDATE a SET
    VLEREDEFAULT_sq = CASE WHEN RTRIM(a.VLEREDEFAULT_sq) LIKE '%:' THEN RTRIM(LEFT(a.VLEREDEFAULT_sq, LEN(a.VLEREDEFAULT_sq) - 1)) ELSE a.VLEREDEFAULT_sq END,
    VLEREDEFAULT_en = CASE WHEN RTRIM(a.VLEREDEFAULT_en) LIKE '%:' THEN RTRIM(LEFT(a.VLEREDEFAULT_en, LEN(a.VLEREDEFAULT_en) - 1)) ELSE a.VLEREDEFAULT_en END,
    VLEREDEFAULT_fr = CASE WHEN RTRIM(a.VLEREDEFAULT_fr) LIKE '%:' THEN RTRIM(LEFT(a.VLEREDEFAULT_fr, LEN(a.VLEREDEFAULT_fr) - 1)) ELSE a.VLEREDEFAULT_fr END
FROM dbo.T_ATRIBUTETRUPI a
JOIN hequr.T_ETIKETAT_45 r ON r.IDATRIBUTETRUPI = a.IDATRIBUTETRUPI;
PRINT 'Etiketa pa dy pika: ' + CAST(@@ROWCOUNT AS varchar(10));

COMMIT;
