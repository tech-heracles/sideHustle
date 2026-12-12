-- 26 (vetem DRAFT): pastrim i licencave, roleve dhe te drejtave te mbetura nga klientet e vjeter
--  * T_ROLDREJTATRUPI: ~153 mije rreshta (92% e tabeles) i perkisnin kokave te fshira prej kohesh -> fshihen
--  * licencat Demo-imb (33) dhe start/Kresha Prod (139) me rolet e tyre (asnje ndermarrje/perdorues) -> fshihen
--  * role te perseritura pa te drejta dhe pa perdorues (RA/RM/RSH/RC/RAS/RA2/RASH/Mobile/01/trial) -> fshihen
--  * licenca 88 'praktike7' (ajo e ndermarrjes AVEC) quhet 'AVEC'
--  * Asistenti: kontrolli i Anketes (CRM e hequr, procedura nuk ekziston) -> fshihet
-- Ruajtja para: C:\Users\Public\DRAFT_para_administrimi_2026-12-12.bak (rikthimi = restore)
SET NOCOUNT ON;
SET XACT_ABORT ON;
IF DB_NAME() NOT LIKE 'DRAFT%'
BEGIN
    PRINT 'Vetem per DRAFT: ' + DB_NAME() + ' nuk ndryshon.';
    RETURN;
END

DECLARE @n int = 1, @gjithsej int = 0;
WHILE @n > 0
BEGIN
    DELETE TOP (20000) t FROM dbo.T_ROLDREJTATRUPI t
    WHERE NOT EXISTS (SELECT 1 FROM dbo.T_ROLDREJTAKOKA k WHERE k.IDDREJTAKOKA = t.IDDREJTAKOKA);
    SET @n = @@ROWCOUNT; SET @gjithsej += @n;
END
PRINT CONCAT('Te drejta pa koke te fshira: ', @gjithsej);

BEGIN TRAN;

DECLARE @rolet TABLE (IDROLI int PRIMARY KEY);
INSERT @rolet
SELECT r.IDROLI FROM dbo.T_ROLI r
WHERE r.IDROLI <> -1
  AND (r.IDLICENCA IN (33, 139) OR r.IDLICENCA IN (1, 88))
  AND NOT EXISTS (SELECT 1 FROM dbo.T_ROLDREJTAKOKA k WHERE k.IDROLI = r.IDROLI)
  AND NOT EXISTS (SELECT 1 FROM dbo.T_ROLPERDORUES p WHERE p.IDROLI = r.IDROLI)
  AND NOT EXISTS (SELECT 1 FROM dbo.T_KONFIGIMPORTI_EMAILKONFIG e WHERE e.IDDESTINACION = r.IDROLI);
DELETE dbo.T_ROLI WHERE IDROLI IN (SELECT IDROLI FROM @rolet);
PRINT CONCAT('Role te fshira: ', @@ROWCOUNT);

IF NOT EXISTS (SELECT 1 FROM dbo.T_ROLI WHERE IDLICENCA IN (33, 139))
   AND NOT EXISTS (SELECT 1 FROM dbo.T_NDERMARJE WHERE IDLICENCA IN (33, 139))
   AND NOT EXISTS (SELECT 1 FROM dbo.T_GRUPENDERMARRJE WHERE IDLICENCA IN (33, 139))
BEGIN
    DELETE dbo.LicencaKomente WHERE IDLicenca IN (33, 139);
    DELETE dbo.T_SERVER_CONNECTIONSTRINGS WHERE IDLICENCA IN (33, 139);
    DELETE dbo.T_KONFIGURIMEFJALEKALIMI WHERE IDLICENCA IN (33, 139);
    DELETE dbo.T_LICENCA WHERE IDLICENCA IN (33, 139);
    PRINT CONCAT('Licenca te fshira: ', @@ROWCOUNT);
END

UPDATE dbo.T_LICENCA SET KODLICENCA = 'AVEC', PERSHKRIMI = 'AVEC' WHERE IDLICENCA = 88 AND KODLICENCA = 'praktike7';

DELETE dbo.T_SP_ASISTENTI WHERE OBJECT_ID(EMRIPROC) IS NULL;
PRINT CONCAT('Kontrolle te Asistentit pa procedure: ', @@ROWCOUNT);

COMMIT;