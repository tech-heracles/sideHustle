/*
  Rollback of 45-etiketat-pa-dy-pika.sql: the labels get their previous text back, except the ones changed after script 45.
  To run 45 again with avec-db-upgrade.ps1 delete its row (ID = 'draft-45') from dbo.T_AVEC_SKEMA.
  Run: sqlcmd -S localhost\HERACLES -d DRAFT -E -C -b -f 65001 -i 45-rollback-etiketat-pa-dy-pika.sql
*/
SET XACT_ABORT ON;
SET NOCOUNT ON;
SET QUOTED_IDENTIFIER ON;

IF OBJECT_ID('hequr.T_ETIKETAT_45') IS NULL
BEGIN
    PRINT 'Skripti 45 nuk eshte ekzekutuar ne kete databaze: asgje per te kthyer.';
    RETURN;
END

BEGIN TRAN;
UPDATE a SET
    VLEREDEFAULT_sq = CASE WHEN r.VLEREDEFAULT_sq LIKE a.VLEREDEFAULT_sq + ':%' OR r.VLEREDEFAULT_sq LIKE a.VLEREDEFAULT_sq + ' :%' THEN r.VLEREDEFAULT_sq ELSE a.VLEREDEFAULT_sq END,
    VLEREDEFAULT_en = CASE WHEN r.VLEREDEFAULT_en LIKE a.VLEREDEFAULT_en + ':%' OR r.VLEREDEFAULT_en LIKE a.VLEREDEFAULT_en + ' :%' THEN r.VLEREDEFAULT_en ELSE a.VLEREDEFAULT_en END,
    VLEREDEFAULT_fr = CASE WHEN r.VLEREDEFAULT_fr LIKE a.VLEREDEFAULT_fr + ':%' OR r.VLEREDEFAULT_fr LIKE a.VLEREDEFAULT_fr + ' :%' THEN r.VLEREDEFAULT_fr ELSE a.VLEREDEFAULT_fr END
FROM dbo.T_ATRIBUTETRUPI a
JOIN hequr.T_ETIKETAT_45 r ON r.IDATRIBUTETRUPI = a.IDATRIBUTETRUPI;
PRINT 'Etiketa te kthyera: ' + CAST(@@ROWCOUNT AS varchar(10));
DROP TABLE hequr.T_ETIKETAT_45;
COMMIT;
