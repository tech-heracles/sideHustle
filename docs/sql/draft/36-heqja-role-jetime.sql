-- 36-heqja-role-jetime.sql (2026-12-17)
-- Fshin rolet e vjetra qe s'kane asnje perdorues dhe asnje te drejte ne ndonje ndermarrje ekzistuese
-- (mbetje nga ndermarrjet e fshira). Pas 34 (pa filter licence) keto dilnin te gjitha te Administrimi > Rolet.
-- Nuk preken: roli -1 dhe IDROLI <= 0, rolet model (MODEL = 0: RA/RM/RSH/RC baze per ndermarrjet e reja),
-- rolet me perdorues, me te drejta ne ndermarrje ekzistuese, ose te perdorura te T_KONFIGIMPORTI_EMAILKONFIG /
-- T_PERDORUESI_LICENCAT. Historiku (T_ROLI_HISTORIK, T_ROLDREJTAKOKA_HISTORIK) mbetet.
-- Idempotent: ekzekutimi i dyte s'gjen asgje.
SET NOCOUNT ON;
SET XACT_ABORT ON;

BEGIN TRAN;

IF OBJECT_ID('tempdb..#roletJetime') IS NOT NULL DROP TABLE #roletJetime;
SELECT r.IDROLI
INTO   #roletJetime
FROM   T_ROLI r
WHERE  r.IDROLI > 0
       AND r.MODEL <> 0
       AND NOT EXISTS (SELECT 1 FROM T_ROLPERDORUES rp WHERE rp.IDROLI = r.IDROLI)
       AND NOT EXISTS (SELECT 1 FROM T_ROLDREJTAKOKA k INNER JOIN T_NDERMARJE n ON n.IDNDERMARJE = k.IDNDERMARRJE WHERE k.IDROLI = r.IDROLI)
       AND NOT EXISTS (SELECT 1 FROM T_KONFIGIMPORTI_EMAILKONFIG e WHERE e.IDDESTINACION = r.IDROLI)
       AND (OBJECT_ID('dbo.T_PERDORUESI_LICENCAT') IS NULL
            OR NOT EXISTS (SELECT 1 FROM T_PERDORUESI_LICENCAT pl WHERE pl.IdRoli = r.IDROLI));

DELETE t
FROM   T_ROLDREJTATRUPI t
       INNER JOIN T_ROLDREJTAKOKA k ON k.IDDREJTAKOKA = t.IDDREJTAKOKA
       INNER JOIN #roletJetime j ON j.IDROLI = k.IDROLI;
PRINT CONCAT('T_ROLDREJTATRUPI: ', @@ROWCOUNT, ' rreshta te fshire');

DELETE k
FROM   T_ROLDREJTAKOKA k
       INNER JOIN #roletJetime j ON j.IDROLI = k.IDROLI;
PRINT CONCAT('T_ROLDREJTAKOKA: ', @@ROWCOUNT, ' rreshta te fshire');

DELETE r
FROM   T_ROLI r
       INNER JOIN #roletJetime j ON j.IDROLI = r.IDROLI;
PRINT CONCAT('T_ROLI: ', @@ROWCOUNT, ' role te vjetra te fshira');

COMMIT;
