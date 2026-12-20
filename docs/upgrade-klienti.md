# Upgrade i databazave te klienteve (versioni i skemes)

Cdo databaze AVEC mban ne `dbo.T_AVEC_SKEMA` skriptet e skemes qe ka marre. Lista e plote, ne rradhen qe u aplikuan
ne DRAFT, eshte `docs/sql/upgrade/manifest.json`. Upgrade-i (`tools/db-upgrade/avec-db-upgrade.ps1`) ekzekuton vetem
skriptet qe databazes i mungojne, me backup te verifikuar para, dhe eshte i rinisshem.

## Kur shkruan nje skript te ri per DRAFT

1. Skripti shkon si zakonisht ne `docs/sql/draft/NN-....sql` ose `docs/sql/optimisation/NN-....sql` (+ rollback).
2. Shtohet ne fund te `manifest.json`:
   `{ "id": "draft-38", "skedari": "draft/38-....sql", "lloji": "auto" }`
   - `kopjeDraft: true` nese skripti ka pjese `IF DB_NAME() LIKE 'DRAFT%'` qe vlejne edhe per klientet qe jane kopje e DRAFT;
   - `vetemKopjeDraft: true` nese skripti kerkon ndermarrjen AVEC te DRAFT (p.sh. te dhena baze);
   - `lloji: "vetem-draft"` per pastrime qe s'duhen kurre te klienti (si 21-pastrimi-i-te-dhenave-test).
   - `prova` nuk duhet per skriptet e reja (vlen vetem per databazat e vjetra pa `T_AVEC_SKEMA`).
3. Ekzekutohet ne DRAFT me upgrade-in (backup + shenimi ne tabele):
   `.\tools\db-upgrade\avec-db-upgrade.ps1 -Databaza DRAFT -Po -BackupDir C:\Users\Public`
4. `release-paketa.ps1` paralajmeron nese DRAFT nuk ka skriptin e fundit te manifest-it.

## Ku udheton upgrade-i

- Cdo sajt i `release-paketa.ps1` ka `Avec\bin\db-upgrade\` (skripti + manifest + skriptet). `bin\` nuk sherbehet nga IIS.
  Keshtu edhe release-i online e ka upgrade-in qe i perket atij versioni te programit.
- `klient-paketa.ps1` / `INSTALO-AVEC.bat`: pas restore-it te `.bak`-ut ekzekutohen skriptet qe `.bak`-ut i mungojne;
  nje databaze ekzistuese vetem kontrollohet (paralajmerim nese i mungon dicka).
- `tools/db-upgrade/upgrade-paketa.ps1`: paketa e upgrade-it per nje klient ekzistues (`UPGRADE.bat` + sajti + `upgrade.json`).

## Upgrade i nje klienti

1. Merr backup-in e tij, restore ne HERACLES si kopje dhe provo:
   `.\tools\db-upgrade\avec-db-upgrade.ps1 -Databaza <kopja> -Kontrollo` (plani), pastaj `-Po` (prova e plote).
2. `.\tools\db-upgrade\upgrade-paketa.ps1 -Klienti <emri> -Dalja <dosje e re> -Server <instanca e tij> -Databaza <db>`
   (`-AvecPass`, `-SqlAdmin 'sa:...'` sipas nevojes; `-PaSajt` per vetem databazen).
3. Te serveri: `UPGRADE.bat` > Run as administrator (`UPGRADE.bat -Kontrollo` tregon vetem planin).

Databaza pa `T_AVEC_SKEMA` (klientet e instaluar para 2026-12-20): upgrade-i gjen bazen me provat e manifest-it,
ose importon `hequr.T_AVEC_UPGRADE` (paketa e Fatos Bregut). Databazat me te vjetra se DRAFT i 2026-11-30 refuzohen:
ato sillen me pare ne skemen e DRAFT-it (`tools/schema-sync`, `docs/sql/klientet`), pastaj `-Baza <id>`.

## Perditesuesi automatik (release online)

    powershell -NoProfile -ExecutionPolicy Bypass -File <sajti i ri>\bin\db-upgrade\avec-db-upgrade.ps1 `
        -Server <instanca> -Databaza <db> [-SqlUser <u> -SqlPass <p>] -Po -Rezultat <skedar.json> [-BackupDir <dosja>]

- Kodi i daljes: 0 = ok, 1 = gabim. `-Kontrollo` = vetem lista e skripteve qe mungojne (`mungojne` ne JSON), pa ndryshime.
- JSON-i: `statusi` (ok/deshtoi), `backup` (rruga e backup-it te verifikuar), `versioni` (skema pas upgrade-it),
  `mungojne`, `ekzekutuar`, `gabimi`, `log`. Log-et: `C:\ProgramData\Avec\db-upgrade\`.
- Pas nje gabimi asgje nga skripti qe deshtoi nuk shenohet; nisja tjeter vazhdon aty dhe ripërdor backup-in e 12 oreve te fundit.
