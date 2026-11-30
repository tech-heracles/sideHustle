/*
  Rollback i DRAFT 20.
  Run: sqlcmd -S localhost\HERACLES -d DRAFT -E -C -b -f 65001 -i 20-rollback-integrimi-firebase-entitetet.sql
*/
DROP TABLE IF EXISTS dbo.T_INTEGRIM_FIREBASE_ENTITET;
GO
