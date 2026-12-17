-- 35-roli-super-te-drejta-te-plota.sql (2026-12-17)
-- Roli -1 (RSU, p.sh. perdoruesi konfig) merr te drejta te plota ne cdo ndermarrje / vit / nivel regjistrimi.
-- Rasti Oltjan Hasalla: ne T_ROLDREJTAKOKA roli -1 kishte D_KONVERTIMI = 1 ("Fature shitje vetem me konvertim")
-- dhe D_KONVURDHER = 1, prandaj Ruaj / Ruaj si Draft ne FST ishin te bllokuara. Keto dy jane kufizime, jo te drejta:
-- per rolin super behen 0; te gjitha te drejtat e tjera behen 1.
-- Idempotent: mund te ekzekutohet disa here. Prek vetem rreshtat e rolit -1.
SET NOCOUNT ON;
SET XACT_ABORT ON;

BEGIN TRAN;

UPDATE T_ROLDREJTAKOKA
SET    D_NDRYSHOCMIMSHITJE = 1,
       D_NDRYSHOCMIMBLERJE = 1,
       D_NDRYSHOZBRITJEANALITIKE = 1,
       D_NDRYSHOZBRITJETOTALE = 1,
       D_KONVERTIMI = 0,
       D_KONVURDHER = 0
WHERE  IDROLI = -1
       AND (ISNULL(D_NDRYSHOCMIMSHITJE, 0) <> 1 OR ISNULL(D_NDRYSHOCMIMBLERJE, 0) <> 1
            OR ISNULL(D_NDRYSHOZBRITJEANALITIKE, 0) <> 1 OR ISNULL(D_NDRYSHOZBRITJETOTALE, 0) <> 1
            OR ISNULL(D_KONVERTIMI, 1) <> 0 OR ISNULL(D_KONVURDHER, 1) <> 0);
PRINT CONCAT('T_ROLDREJTAKOKA (roli -1): ', @@ROWCOUNT, ' rreshta te ndryshuar');

UPDATE t
SET    D_MOD = 1, D_FSH = 1, D_AMB = 1, D_SHTIM = 1, D_GJITHEDOK = 1, D_SHTIMDRAFT = 1, D_MODIFIKIMDRAFT = 1,
       D_KERKO = 1, D_EKSPORTO = 1, D_PRINTO = 1, D_ARKIVA = 1, D_KONVERTO = 1, D_PEZULLO = 1, D_AUTOKONVERTO = 1
FROM   T_ROLDREJTATRUPI t
       INNER JOIN T_ROLDREJTAKOKA k ON k.IDDREJTAKOKA = t.IDDREJTAKOKA
WHERE  k.IDROLI = -1
       AND (ISNULL(t.D_MOD, 0) = 0 OR ISNULL(t.D_FSH, 0) = 0 OR ISNULL(t.D_AMB, 0) = 0 OR ISNULL(t.D_SHTIM, 0) = 0
            OR ISNULL(t.D_GJITHEDOK, 0) = 0 OR ISNULL(t.D_SHTIMDRAFT, 0) = 0 OR ISNULL(t.D_MODIFIKIMDRAFT, 0) = 0
            OR ISNULL(t.D_KERKO, 0) = 0 OR ISNULL(t.D_EKSPORTO, 0) = 0 OR ISNULL(t.D_PRINTO, 0) = 0
            OR ISNULL(t.D_ARKIVA, 0) = 0 OR ISNULL(t.D_KONVERTO, 0) = 0 OR ISNULL(t.D_PEZULLO, 0) = 0
            OR ISNULL(t.D_AUTOKONVERTO, 0) = 0);
PRINT CONCAT('T_ROLDREJTATRUPI (roli -1): ', @@ROWCOUNT, ' rreshta te ndryshuar');

COMMIT;

-- Kontroll: ndermarrje / vite aktive pa te drejta per rolin -1 (keto duhen hapur nga Administrimi > Rolet > Klono te drejta)
SELECT n.IDNDERMARJE, n.NDERMARJEKODI, nv.IDVITI, nv.VITI, Gjendja = 'Roli -1 pa te drejta'
FROM   T_NDERMARJE n
       INNER JOIN T_NDERMARJEVITI nv ON nv.IDNDERMARJE = n.IDNDERMARJE
WHERE  n.IDNDERMARJE > 0 AND n.IDSTATUSDOK <> 2 AND n.AKTIV = 1
       AND NOT EXISTS (SELECT 1 FROM T_ROLDREJTAKOKA k WHERE k.IDROLI = -1 AND k.IDNDERMARRJE = n.IDNDERMARJE AND k.IDVITI = nv.IDVITI)
ORDER BY n.IDNDERMARJE, nv.VITI;
