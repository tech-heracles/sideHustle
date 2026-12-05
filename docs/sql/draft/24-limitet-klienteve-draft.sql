-- DRAFT: klientet e seed-it (KLTEST, HOTEL, AGJENCI, SHUMICE, PAKICE) kishin LIMITBLLOKUES = 1 dhe LIMITPARALAJMERUES = 1,
-- qe me KKLKF = Po bllokonte cdo fature me status 1 per ta (edhe nga UI). Limit 0 = pa limit.
-- Vetem per databazat DRAFT*; rollback: 24-rollback-limitet-klienteve-draft.sql
SET NOCOUNT ON;
IF DB_NAME() NOT LIKE 'DRAFT%'
BEGIN
    PRINT 'Vetem per DRAFT: ' + DB_NAME() + ' nuk ndryshon.';
    RETURN;
END
UPDATE dbo.T_KLIENTFURNITOR
SET LIMITBLLOKUES = 0, LIMITPARALAJMERUES = 0
WHERE LIMITBLLOKUES = 1 AND LIMITPARALAJMERUES = 1
  AND KODKLIENTFURNITOR IN ('KLTEST', 'HOTEL', 'AGJENCI', 'SHUMICE', 'PAKICE');
PRINT CONCAT('Klientet e ndryshuar: ', @@ROWCOUNT);
