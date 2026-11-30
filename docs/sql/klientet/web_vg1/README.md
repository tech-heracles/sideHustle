# web_vg1: skema si DRAFT (2026-11-30 / 12-01)

Klient potencial, vetem Accounting (pa Operations/POS). Burimi: `C:\Sites\web_vg1-20261130050113-(...)-Full.bak`
(server NX-AW-SRV, 6,4 GB), restauruar si `web_vg1` ne `localhost\HERACLES`.

## Cfare u be, me rradhe

1. **Restore** si databaze e re `web_vg1` (DRAFT dhe web_vg nuk u prekën).
2. **Backup para cdo ndryshimi**: `MSSQL\Backup\web_vg1_restauruar_para_sinkronizimit_2026-11-30.bak` (CHECKSUM).
   Rikthimi i plote = RESTORE nga ky file.
3. **Firebase**: kompania DRAFT (`companies/GbKqo75UJIdNXEYPAkZE/erpIntegrations/avec`) `config.database = web_vg1`
   (e ndryshoi Alkid). `syncEnabled` eshte ende `true` dhe `company = AVEC`: per klient vetem-kontabilitet duhet `false`
   (`INTEGRIM-F5\draft-db-web_vg1.js` e ben, `--kthe` e kthen si ishte).
4. **Optimizimet** `docs/sql/optimisation` 00-45 (te gjitha, pa rollback-et): ok, asnje gabim.
5. **Skriptet DRAFT** `docs/sql/draft` 01, 03-13, 15-20: ok, asnje gabim. Nuk u ekzekutuan:
   - 02 (celesat e punonjesve): ndryshon/fshin te dhena te koduara, kerkon vendim (shih "Te hapura");
   - 14 (numrat automatike): vlen vetem per ndermarrjen AVEC, qe web_vg1 nuk e ka;
   - 21 (pastrimi i te dhenave test): FSHIN te dhenat, nuk vlen per klient;
   - `*-pastrimi-perfundimtar.sql`: rreshtat/objektet e hequra mbeten ne skemen `[hequr]` derisa te provohet programi.
   Skriptet 06, 07, 12, 17 zgjasin 18-35 min secili (DELETE ne T_KONFIGAMBJENTE kontrollon ~100 FK pa indeks).
6. **Krahasimi i skemes** me `tools/schema-sync/krahaso.py` (DRAFT -> web_vg1) pas hapave 4-5:
   `01-skema-si-draft-raport.txt` + `01-skema-si-draft.sql` (aplikuar, 0 gabime), pastaj `02-hapesirat.sql`
   (49 module qe ndryshonin vetem ne fund rreshti). Verifikimi perfundimtar: `03-verifikimi-raport.txt`.

## Diferencat qe u rregulluan nga krahasimi (pas skripteve)

- 40 procedura/trigera me tekst tjeter nga DRAFT -> rikrijuar nga DRAFT (14 KOKASHITJE qe perdorin TEDHENAPERPROJEKTIN,
  3 PRC_RAP_*, ETAPAAPROVIMI, NENGRUPILLOGARIA, LLOGARISHPERNDARJEQK, PERDORUES_FAVORITE, 2 trigera integrimi etj.).
- 9 module qe ndryshonin vetem ne hapesira.
- 6 procedura `prc_T_TEMPIMPORTSHITJE*_1_*` (DRAFT nuk i ka) -> skema `[hequr]`.
- Tabela `T_ROLDREJTATRUPI_NIVELEREGJISTRIMI_GABIM` -> krijuar.
- Kolona `TEDHENAPERPROJEKTIN varchar(max)` ne T_KOKASHITJE dhe T_KOKASHITJEHISTORIK -> shtuar.

## Gjendja tani (03-verifikimi-raport.txt)

Module, kolona, indekse, FK, check dhe tipe: **identike me DRAFT**. Mbeten me qellim (te dhena te klientit):
- 63 tabela qe DRAFT nuk i ka: importe Excel (`*$`, `Electronics*`, `IlirArt`), `AA_*`, 6 tabela CRM me te dhena,
  `T_TEMPIMPORTSHITJE*_1*`, `db_accessadmin.webinf_trace`. Programi nuk i perdor.
- 12 indekse te klientit (T_TRUPISHITJE, T_TRUPIMAGAZINA, T_KOKASHITJE ...): nuk demtojne, ndihmojne raportet.
- Skema `[hequr]`: 883 objekte/tabela nga skriptet 05-17 (konfigurime/te drejta/raporte te moduleve te hequra:
  88 k T_ATRIBUTETRUPI, 46 k T_ROLDREJTATRUPI, 38 k T_KUSHTEMPLATE, 31 k T_GRIDATRUPI, 1 483 T_KONFIGAMBJENTE te papërdorura ...).
  Asnje dokument nuk u prek: 19 005 artikuj, 351 439 shitje, 824 465 flete kontabel, 11 586 klientë/furnitorë.

## Te hapura

- **Celesi i punonjesve**: web_vg1 ka master key te serverit te klientit (jo te hapur ketu), si web_vg. Faqet e Burimeve
  Njerezore deshtojne derisa te hapet me fjalekalimin origjinal ose te rikrijohet celesi (skripti 02 / bugs\02-web_vg.sql,
  qe humb te dhenat e koduara).
- `syncEnabled` ne Firebase (pika 3).
- Pastrimi perfundimtar i `[hequr]` pasi te provohet programi.

## Perseritja per nje klient tjeter

```
sqlcmd ... -d <db> -I -b -t 0 -f 65001 -i docs\sql\optimisation\NN-*.sql      (00-45, me rradhe)
sqlcmd ... -d <db> -I -b -t 0 -f 65001 -i docs\sql\draft\NN-*.sql             (01, 03-13, 15-20)
set AVEC_SQL_USER=... & set AVEC_SQL_PASSWORD=...
python tools\schema-sync\krahaso.py --server localhost\HERACLES --burim DRAFT --objektiv <db> --dalja docs\sql\klientet\<db>\01-skema-si-draft
sqlcmd ... -d <db> -C -f 65001 -i docs\sql\klientet\<db>\01-skema-si-draft.sql   (pa -b), pastaj rinis krahaso.py
```
