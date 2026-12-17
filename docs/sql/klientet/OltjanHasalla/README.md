# Oltjan Hasalla: databaza AVEC (2026-12-16)

Burimi: backup-i `web202512151038.bak` i serverit të klientit (DESKTOP-0GD5CFC, SQL Server 2017 RTM, instanca default,
databaza `web`, emrat logjikë `WebInf`, `WebInf_log1`, `WebInf_log2`). Serveri i klientit mbetet SQL 2017, prandaj
gjithçka u bë në `localhost\SQL2017` (Express 14.0.1000) dhe backup-i final restaurohet atje si databaza `AVEC`
(databaza `web` mbetet për Alpha-n e vjetër).

Rradha e ekzekutuar mbi AVEC në localhost\SQL2017:

| # | Skripti | Çfarë bën |
|---|---------|-----------|
| 1 | `01-apliko-skriptet.ps1` | backup COPY_ONLY, draft 01, 03-13, 15-20, 22-29, 31-33 (11 me `11-objekte-te-pavlefshme-klient.sql`) |
| 2 | `02-fshirja-e-ndermarrjeve.sql` | mban vetëm ndërmarrjet me vit 2026 (OH2 11525, OH3 11526, ET1 12047), AON Shpk 12124 (me kërkesë të Alkid-it) dhe modelet -1, -2, -3; 49 → 7 |
| 3 | optimisation 00-48 | të gjitha, pa rollback-et |
| 4 | `03-skema-si-draft.sql` | nga `tools/schema-sync/krahaso.py --server localhost\SQL2017 --server-burim localhost\HERACLES --burim DRAFT --objektiv AVEC`; mbeten vetëm dallime emrash me shkronja të mëdha/vogla dhe T_LICENCA.NR* numeric(9) vs int |
| 5 | `04-te-dhena-jetime.sql` | rreshtat pa ndërmarrje (tabela pa FK te T_NDERMARJE: historikë, dizajne raportesh, pagat, punonjës, karta) me gjithë pasardhësit |
| 6 | `05-tabela-jashte-draft.sql` | tabelat që s'janë në DRAFT (kopje/importe të vjetra): DROP, ose [hequr] nëse i përmend ndonjë modul |
| 7 | rebuild indekse, sp_updatestats, RECOVERY SIMPLE, shrink log, CHECKDB | |

Kontrolli i ambjenteve (problemi "Missing - cache idKonfigAmbjente" te Vasili): 216 ambjente kaluan te `[hequr]` nga draft
06/07/12/17/28 (module të hequra, si në DRAFT); asnjë kolonë `IDKONFIGAMBJENTE*` në dbo nuk i referon. Mbeten 4 rreshta
të vjetër në T_LUPAMULTIPLE me IDKONFIGAMBJENTELUPA që s'ekziston (ishin edhe para skripteve).

Gotcha-t:
- `Get-ChildItem -Filter '[0-9][0-9]-*.sql'` nuk gjen asgjë (filtri i Windows nuk njeh kllapat): përdor `-match '^\d\d-'`.
- draft 11 ndalon nëse teksti i procedurave të klientit ndryshon nga ai i DRAFT; varianti i klientit i lë ato për krahaso.py.
- draft 29 kërkonte vetëm ndërmarrjet ekzistuese (rregulluar në repo).
- Mirëmbajtja me sqlcmd kërkon `-I` (QUOTED_IDENTIFIER) për indekset e filtruara.

Pas backup-it të parë (Alkid, 2026-12-16): u shtua përdoruesi `konfig` (IDPERDORUES 35334, rol -1, hash-i PBKDF2 i DRAFT),
sepse databaza e klientit nuk e kishte. Backup-i final u rifut në paketë.

## 2026-12-17: licenca vetëm në Firebase + konfig me të drejta të plota

`06-pa-filter-licence-dhe-konfig.sql` (= draft 34 + 35) u ekzekutua mbi AVEC në localhost\SQL2017 (34 dhe 35 edhe mbi DRAFT) dhe duhet ekzekutuar në serverin e klientit:

    sqlcmd -S localhost -E -C -d AVEC -I -b -f 65001 -i 06-pa-filter-licence-dhe-konfig.sql

- 26 procedura (rolet, përdoruesit, ndërmarrjet, grupet e ndërmarrjeve) nuk filtrojnë më sipas IDLICENCA: AVEC kishte rolet/ndërmarrjet e klientit
  në licencën 88 dhe konfig (rol -1) në licencën 1, prandaj Administrimi > Rolet nuk i shfaqte rolet e klientit. Rollback: draft\34-rollback-pa-filter-licence.sql.
- Roli -1 kishte në T_ROLDREJTAKOKA `D_KONVERTIMI = 1` ("Faturë shitje vetëm me konvertim") dhe `D_KONVURDHER = 1`: Ruaj / Ruaj si Draft në FST
  ishin të çaktivizuara. Tani 0, dhe të gjitha të drejtat e tjera të rolit -1 = 1. Rolin -1 e kanë edhe kot, kevi, detion, admira, dorina (aktivë).
