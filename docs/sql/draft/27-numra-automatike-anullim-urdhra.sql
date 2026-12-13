-- 27: numrat automatike per anullimin e arketimit (AAOPT) dhe urdhrat e pageses (UPA, UP) (2026-12-13)
-- 14-numra-automatike.sql lidhi vetem ARKETIM/PAGESE me formatin "Arka" dhe A/P me formatin "Banka".
-- AAOPT (anullim arketimi), UPA dhe UP (urdher pagese) kerkonin ende numer te shkruar me dore.
-- Ketu cdo ndermarrje merr per AAOPT te njejtin format qe perdor ARKETIM, dhe per UPA/UP formatin qe perdor A (Derdhje).
-- (DRAFT: AVEC -> 270 Arka / 269 Banka; web_vg: ndermarrjet 11107 dhe 11118, qe i kane te lidhur ARKETIM dhe A.)
-- Prek vetem konfigurimet pa numer te lidhur; ndermarrjet pa numer automatik per ARKETIM/A mbeten si jane.
-- Rollback: 27-rollback-numra-automatike-anullim-urdhra.sql
SET NOCOUNT ON;
SET XACT_ABORT ON;
BEGIN TRAN;

DECLARE @lidhje TABLE (burimi VARCHAR(30), konfigurimi VARCHAR(30));
INSERT INTO @lidhje VALUES ('ARKETIM', 'AAOPT'), ('A', 'UPA'), ('A', 'UP');

UPDATE a SET a.IDNRAUTOMATIK = b.IDNRAUTOMATIK
FROM T_ATRIBUTETRUPI a
JOIN T_KONFIGAMBJENTE k ON k.IDKONFIGAMBJENTE = a.IDKONFIGAMBJENTE
JOIN @lidhje l ON l.konfigurimi = k.KODKONFIGAMBJENTE
JOIN T_KONFIGAMBJENTE kb ON kb.IDNDERMARJE = k.IDNDERMARJE AND kb.KODKONFIGAMBJENTE = l.burimi
JOIN T_ATRIBUTETRUPI b ON b.IDKONFIGAMBJENTE = kb.IDKONFIGAMBJENTE AND b.IDKONTROLL = 11 AND b.IDNRAUTOMATIK IS NOT NULL
WHERE a.IDKONTROLL = 11 AND a.IDNRAUTOMATIK IS NULL;

PRINT 'Konfigurime te lidhura: ' + CAST(@@ROWCOUNT AS VARCHAR);
COMMIT;
