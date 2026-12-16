/*
  29 - Raportet 78 (permbledheseDetajuarUrdherPagesa) dhe 79 (permbledheseUrdherPagesa)
  nuk kishin rresht ne T_RAPXDESIGN per kompanite (vetem per -2). Raporti.aspx hapej me
  "Sequence contains no elements" dhe faqja e filtrave dilte e prishur.

  Shton lidhjen dizajn x ndermarrje per cdo IDNDERMARJE qe ekziston ne T_RAPXDESIGN
  (kompani reale dhe shabllonet -1/-3...), vetem aty ku mungon.
  ID-te e shtuara ruhen ne hequr.T_RAPXDESIGN_29 per rollback.
  Ekzekutuar: DRAFT, web_vg (2026-12-13).
*/
SET NOCOUNT ON;
SET XACT_ABORT ON;

IF SCHEMA_ID('hequr') IS NULL EXEC('CREATE SCHEMA hequr');
IF OBJECT_ID('hequr.T_RAPXDESIGN_29') IS NULL
    CREATE TABLE hequr.T_RAPXDESIGN_29 (IDRAPXDESIGN INT NOT NULL PRIMARY KEY);

BEGIN TRAN;

DECLARE @shtuar TABLE (IDRAPXDESIGN INT);

INSERT INTO T_RAPXDESIGN (IDNDERMARJE, IDDESIGN, Zgjedhur)
OUTPUT inserted.IDRAPXDESIGN INTO @shtuar
SELECT n.IDNDERMARJE, d.IDRAPORTDESING, NULL
FROM T_RAPORTDESING d
CROSS JOIN (SELECT DISTINCT x.IDNDERMARJE FROM T_RAPXDESIGN x
            WHERE x.IDNDERMARJE IS NOT NULL
              AND EXISTS (SELECT 1 FROM T_NDERMARJE nd WHERE nd.IDNDERMARJE = x.IDNDERMARJE)) n   -- klientet kane rreshta jetime (ndermarrje te fshira)
WHERE d.IDRAPORTI IN (78, 79)
  AND NOT EXISTS (SELECT 1 FROM T_RAPXDESIGN x
                  WHERE x.IDDESIGN = d.IDRAPORTDESING AND x.IDNDERMARJE = n.IDNDERMARJE);

INSERT INTO hequr.T_RAPXDESIGN_29 (IDRAPXDESIGN) SELECT IDRAPXDESIGN FROM @shtuar;

SELECT COUNT(*) AS lidhje_te_shtuara FROM @shtuar;

COMMIT;
