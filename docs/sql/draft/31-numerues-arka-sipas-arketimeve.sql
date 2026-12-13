/*
  31 - Numeruesit automatike te Arkes/Bankes (nrDokumenti_TextBox, komponenti 301) sipas dokumenteve ekzistuese.

  Shkaku: arketimet automatike te shitjeve te AVEC POS merrnin numrin e fatures (FSHmag) dhe nuk e levizin numeruesin
  e arkes (p.sh. 270 "Arka"), keshtu arketimet e mevonshme ne app dyfishonin numrat. Kodi (clsKokaShitje.ArketimMeNrAutomatik,
  ShitjetPos) tani merr numrin nga numeruesi dhe e rrit. Ky skript rregullon te dhenat e vjetra: per cdo numerues pa prefiks/
  sufiks me periudhe vjetore (3) ose pa limit (4), ngre VLERA e T_NRAUTOMATIKFUNDIT te periudhes ne max(NRDOKUMENTI numerik)
  te veprimeve te arkes/bankes te konfigurimeve qe e perdorin. Nuk ul asnjehere numeruesin.

  Idempotent. Vlerat e vjetra ruhen ne hequr.NRAUTOMATIKFUNDIT_31; rollback: 31-rollback-numerues-arka-sipas-arketimeve.sql
*/
SET NOCOUNT ON;
SET XACT_ABORT ON;
BEGIN TRAN;

IF OBJECT_ID('hequr.NRAUTOMATIKFUNDIT_31') IS NULL
    CREATE TABLE hequr.NRAUTOMATIKFUNDIT_31 (IDNRAUTOFUNDIT int NOT NULL, IDNRAUTOM int NOT NULL, VLERA_VJETER varchar(100) NULL,
        VLERA_RE varchar(100) NULL, DTNDRYSHIMI datetime NOT NULL DEFAULT GETDATE());

;WITH numeruesit AS (
    SELECT DISTINCT n.IDNRAUTOM, n.PERIUDHANRAUTOM, a.IDKONFIGAMBJENTE
    FROM dbo.T_ATRIBUTETRUPI a
    JOIN dbo.T_KONTROLLE k ON k.IDKONTROLL = a.IDKONTROLL
    JOIN dbo.T_NRAUTOM n ON n.IDNRAUTOM = a.IDNRAUTOMATIK
    WHERE k.KODKONTROLL = 'nrDokumenti_TextBox' AND k.IDKOMPONENTE = 301
      AND n.PERIUDHANRAUTOM IN (3, 4) AND ISNULL(n.MAJTASNRAUTOM, '') = '' AND ISNULL(n.DJATHTASNRAUTOM, '') = ''
),
maks AS (
    SELECT f.IDNRAUTOFUNDIT, f.IDNRAUTOM, f.VLERA,
           MAX(TRY_CAST(v.NRDOKUMENTI AS bigint)) AS MAKS
    FROM dbo.T_NRAUTOMATIKFUNDIT f
    JOIN numeruesit nu ON nu.IDNRAUTOM = f.IDNRAUTOM
    JOIN dbo.T_VEPRIMBANKAKOKA v ON v.IDKONFIGAMBJENTE = nu.IDKONFIGAMBJENTE AND v.IDNDERMARJE = f.IDNDERMARJE
         AND (nu.PERIUDHANRAUTOM = 4 OR YEAR(v.DATEDOKUMENTI) = YEAR(f.DATA))
    GROUP BY f.IDNRAUTOFUNDIT, f.IDNRAUTOM, f.VLERA
)
UPDATE f SET VLERA = CAST(m.MAKS AS varchar(100)), DTMODIFIKIMI = GETDATE()
OUTPUT inserted.IDNRAUTOFUNDIT, inserted.IDNRAUTOM, deleted.VLERA, inserted.VLERA, GETDATE()
    INTO hequr.NRAUTOMATIKFUNDIT_31 (IDNRAUTOFUNDIT, IDNRAUTOM, VLERA_VJETER, VLERA_RE, DTNDRYSHIMI)
FROM dbo.T_NRAUTOMATIKFUNDIT f
JOIN maks m ON m.IDNRAUTOFUNDIT = f.IDNRAUTOFUNDIT
WHERE m.MAKS IS NOT NULL AND m.MAKS > ISNULL(TRY_CAST(f.VLERA AS bigint), 0);

PRINT CONCAT('31: numerues te ngritur: ', @@ROWCOUNT);
COMMIT;
