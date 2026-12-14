/*
  32 - Heqja e objekteve te vdekura T_TEST dhe dbo.merrIDMonedhe (kontrolli i Inventarit, 2026-12-14).

  T_TEST (7 rreshta prove) ka kolonen e llogaritur sasiaprog = dbo.merrIDMonedhe(IDArt, sasia), ndersa funksioni
  lexon vetem nga T_TEST. Asnje procedure, view, funksion tjeter apo kod C#/JS nuk i perdor. Varesia e kolones
  se llogaritur bllokonte ALTER te funksionit.

  Idempotent. Rollback (rikrijon funksionin, tabelen dhe 7 rreshtat): 32-rollback-heqja-t-test-merridmonedhe.sql
*/
SET NOCOUNT ON;
SET XACT_ABORT ON;
BEGIN TRAN;

IF EXISTS (SELECT 1 FROM sys.sql_expression_dependencies d
           WHERE d.referenced_entity_name IN ('T_TEST', 'merrIDMonedhe')
             AND d.referencing_id NOT IN (OBJECT_ID('dbo.T_TEST'), ISNULL(OBJECT_ID('dbo.merrIDMonedhe'), 0)))
    THROW 50032, 'T_TEST/merrIDMonedhe perdoren nga objekte te tjera - skripti ndalon.', 1;

IF OBJECT_ID('dbo.T_TEST', 'U') IS NOT NULL
    DROP TABLE dbo.T_TEST;

IF OBJECT_ID('dbo.merrIDMonedhe', 'FN') IS NOT NULL
    DROP FUNCTION dbo.merrIDMonedhe;

COMMIT;
PRINT '32: T_TEST dhe merrIDMonedhe u hoqen.';
