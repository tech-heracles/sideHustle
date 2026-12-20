# AVEC Accounting: go-live at the client

Follow the steps in order. Each step says how to check it worked. Steps marked **STOP** must pass before you
continue; if one fails, stop there and roll back (section 8) rather than pushing on.

Everything referred to here is in this repository:

| What | Where |
|---|---|
| Database scripts 00, 01, 02, 04–26 (each has a `NN-rollback-...sql` next to it) | `docs/sql/optimisation/` |
| Runs all of them in order, stops at the first error, safe to run again, writes a `.log` next to it | `docs/sql/optimisation/apply-optimisation.ps1` |
| Undoes all of them in reverse order, back to exactly how that database was | `docs/sql/optimisation/rollback-optimisation.ps1` |
| Index usage report (read only) | `docs/sql/diagnostics/index-usage-trupimagazina.sql` |
| IIS app-pool settings | `tools/iis-keep-warm.ps1` |
| Builds the precompiled release package (publish + aspnet_compiler + zip); `-Publiko` also publishes it online | `tools/release-paketa.ps1` |
| Online releases and automatic updates of client servers (section 10) | `tools/release-online/` |
| Compiles the pages of a site installed from source (development server), no admin rights needed | `tools/precompile-sajtin.ps1` |
| AVEC installation key rotation | `tools/rotate-avec-key.ps1` |

---

## 1. Before you go (at the office)

1. **Rotate the leaked secrets.** The repository was public with secrets in its history.
   - Revoke the two Google Cloud service-account keys that were committed, create new ones, and scrub them from the
     git history (e.g. `git filter-repo`), then force-push and re-clone everywhere.
   - Rotate the INTEGRIM-F5 service-account key.
   - Rotate the AVEC installation key: `tools\rotate-avec-key.ps1 -ServiceAccount <new key json>`.
   - Check: the old keys show as deleted in the Google Cloud console; login on the local site still works.
2. **Build the release** from a clean checkout of `main`:
   `MSBuild.exe PlatinumWeb.sln -p:Configuration=Release -m`. It must finish with 0 errors.
3. **Prepare the site package**: copy `C:\Sites\Avec` (the local site, already on this build) to a USB drive or
   share, **without** `log\`, `App_Data\`, `Arkiva\`, `CUSTOMREPORTS\`, `Import\`,
   `avecLicense.config` and `machineKey.config` (there is no `connectionStrings.config` any more: every database
   connection comes only from the licence in Firebase). Those are server-specific or hold the client's own files (photo
   archive, reports they designed, uploaded imports) and are kept at the client (step 5).
4. **Licence.** In the Firebase console, check the client's company: `avecAccounting.active = true` and
   `endDate` well in the future. (Locally "Tona F" had expired and blocked every login.) Note the installation id
   and key you will put in the client's `avecLicense.config`.
5. Take this document, the rollback scripts and the previous build of their site with you.

## 2. Check the client server

1. **SQL Server edition and version** (run in SSMS):
   ```sql
   SELECT SERVERPROPERTY('Edition'), SERVERPROPERTY('ProductVersion'), SERVERPROPERTY('ProductLevel');
   EXEC sp_spaceused;   -- database size
   ```
   - **Express edition:** the database cannot grow past **10 GB** (data file) and SQL uses at most ~1.4 GB of memory.
     If the database is near 10 GB, plan the move to Standard edition before anything else.
   - **SQL Server 2016 SP1 or newer** is required (script 22 uses `CREATE OR ALTER`).
   - Install the latest **cumulative update** for their SQL Server version (an unpatched SQL Server 2025 crashed
     internally on our test machine).
2. **Disk space**: at least the size of the database free for the backup, plus ~2 GB for index rebuilds.
3. **Windows / IIS**: .NET Framework 4.8+. DevExpress does **not** need to be installed: the package carries its
   DevExpress 18.2 DLLs in `bin\` (55 files, every one `Web.config` references).

## 3. Rehearsal on a copy (do not skip)

Do this on a test server or a second database on their server, **not** on the live database.

1. Restore last night's backup of their database as e.g. `<db>_test`. Check whether an earlier version of the
   scripts was already run on it (any row while `T_OPTIMIZIM_RUAJTJE` does not exist yet = yes; then see section 8 before applying):
   ```sql
   SELECT name FROM sys.indexes WHERE name IN ('IX_T_KOKASHITJE_IDNDERM_NRDOK', 'IX_T_KODBARI_PERSHKRIMI', 'IX_T_VITET_IDNDERMARJE')
   UNION ALL SELECT name FROM sys.procedures WHERE name = 'prc_T_ARTIKULLI_ruajImport';
   ```
2. Run the scripts: `.\apply-optimisation.ps1 -Server '<server\instance>' -Database '<db>_test'`.
   - Check: every script prints `ok`, then `Te gjitha skriptet u aplikuan`. Note how long the first run takes: it
     drops and builds indexes, so on a large database it can take several minutes and locks those tables while it
     runs. That is the time to plan for in step 4 (a second run only takes seconds).
   - Script 00 first saves, in `dbo.T_OPTIMIZIM_RUAJTJE`, the definition of every procedure and index the other
     scripts change, exactly as it is in **their** database. Their database may have other versions of these
     procedures or other indexes than ours; the rollback puts back theirs, not ours. **Never delete that table**
     while the optimisations are in place.
   - Script 01 only drops an index when another index in their database covers it. The log lists each one as
     `u hoq` (dropped) or `u la` (kept).
   - Then test the way back on the copy: `.\rollback-optimisation.ps1 -Server '<server\instance>' -Database
     '<db>_test'` must end with `Te gjitha skriptet u rikthyen`; then run `apply-optimisation.ps1` again. (Tested on
     a copy of AVEC and on our test database: after the rollback every procedure and index was identical to before,
     and applying again gave the same result as the first time.)
3. Point a copy of the site at `<db>_test` and check **with their real files**:
   - Sales, purchases, warehouse exits/transfers (FDT), production entries (FHTT), items: run **Kontrollo**, then **Importo**.
   - Their **"dev post"** file (columns `barcode, produkti, kosto, sasia, dataSkadences`) and their own format for
     `MagazineFDT.xlsx`: these formats exist only at the client and were not tested by us.
   - Two people importing at the same time (two PCs or two browsers): no document may fail with
     *"Dokumenti nuk mund te importohet ne kete moment"*.
4. **STOP** if anything differs from what users expect. Compare at least: stock of a few busy items, the trial
   balance for the current month, and one imported document of each type against the same document saved by hand.

## 4. Go-live window (outside working hours)

1. Tell users to log out; everyone is logged out by the deploy anyway.
2. **Full backup** of the live database (`BACKUP DATABASE ... WITH COPY_ONLY, CHECKSUM`) and a copy of the current
   site folder. **STOP** until both exist and the backup verifies (`RESTORE VERIFYONLY`).
3. **Their production settings.** Our `Web.config` points fiscalization to the tax authority's **test** services
   (`einvoice-test`, `efiskalizimi-test`) and has our software/maintainer codes. Their current `Web.config` has their
   production values, and the package overwrites it. Before copying anything, put these six keys, with the values
   from **their current** `Web.config`, into their `avecLicense.config` (values there take precedence over
   `Web.config`; see the commented block in `avecLicense.example.config`): `urlEinvoice`, `urlFiskalizimi`,
   `urlFiskalizimiApp`, `kodSoftueri`, `kodMirembajtesi`, `webhookAuthToken`. Also compare their `Web.config` with ours
   and carry over any other `appSettings` value that differs (e.g. mail settings) the same way. **STOP** if any of
   their URLs still contains `test` and they fiscalize for real.
4. Run `apply-optimisation.ps1` on the live database. **STOP** if any script fails. Keep the `.log` it writes.

## 5. Deploy the site

The package (`Avec-release-<date>.zip`, built with `tools\release-paketa.ps1`) is **precompiled**: every page,
control, theme and `Global.asax` is already compiled into `bin\App_*.dll`, the `.aspx` files are only markers
(`PrecompiledApp.config`, `updatable="false"`). The server compiles nothing: the first request after the start only
loads the DLLs (~30 s once on a new server, ~8 s after later restarts), then each page opens in 1–5 s the first time.
Consequences: (a) the package must be installed **whole** into an empty folder, never copied over an older site
(old `.aspx` files left behind would not run); (b) later updates are always a whole new package, never single
`.aspx`/`.js` files and never `tools\deploy-local.ps1` (that is for the development server only). After this first
install, later versions can install themselves from the online release bucket (section 10).

1. Stop the app pool.
2. Rename the current site folder (e.g. `Avec` → `Avec-old-<date>`): it is the backup and the way back.
3. Extract the zip so that its `Avec` folder becomes the site folder (same path as before, so IIS needs no change).
4. From the old folder copy into the new one: `machineKey.config`, `avecLicense.config` (with the production settings from step 4.3),
   and the folders `Arkiva`, `CUSTOMREPORTS`, `Import`, `log`, `App_Data`,
   `UploadFiles`, `AvecExport`. If the site has no `avecLicense.config` yet, create it from
   `avecLicense.example.config` with the installation id/key from step 1.4 and the production settings from step 4.3.
   Keep the package's `Web.config`: the server's own settings live in `avecLicense.config` (step 4.3).
   Do **not** copy `connectionStrings.config`: the database connection comes only from the licence in Firebase
   (instance + database of the licence, shared `AVEC` SQL user). If the server has several licences, set
   `AvecLicencaKryesore` (licence id) in `avecLicense.config` for the database used before login.
   Then, as administrator on the client server, encrypt its secrets for that machine only:
   `.\tools\enkripto-sekretet.ps1 -Rruga <site>\avecLicense.config` (values become `dpapi:...`; a copy of the file
   opens nowhere else). Run it again after every key change.
5. **Delete the old compiled copies** of the site (as administrator, with the app pool stopped): the folder
   `C:\Windows\Microsoft.NET\Framework64\v4.0.30319\Temporary ASP.NET Files\root\<folder of this site>` (or all of
   `root\*` if this server runs only AVEC). Otherwise ASP.NET can keep serving the old theme (seen in testing: a
   stylesheet of the old version was still linked and gave 404).
6. App pool: 64-bit (32-bit applications **off**). Run `tools\iis-keep-warm.ps1` as administrator (pool name in
   the script is `AvecPool`; change it if theirs differs): idle timeout 0, AlwaysRunning, recycle at 03:00.
7. Start the app pool and open the login page once (~30 s the very first time). Way back if anything is wrong:
   stop the pool, rename the folders back, start the pool.
8. A server installed before 2026-12-17 still has the old site folder / IIS site / app pool names. Once it runs this
   version, run as administrator `tools\iis-riemerto-sajtin.ps1 -DosjaVjeter <old folder> -PoolVjeter <old pool>`
   (moves it to `C:\Sites\Avec`, site `Avec`, pool `AvecPool` and grants the new pool identity the folder rights),
   then update `sajti`/`appPool` in the online updater's `config.json`.

For a site installed from source instead of the package (the development server), run
`tools\precompile-sajtin.ps1 -Rruga <site folder>` after every update of `bin` or `Web.config`
(`tools\deploy-local.ps1` does it at the end): it compiles the pages in place so the first user does not wait minutes.

## 6. Checks after the deploy

1. Login works, the company list shows their company. **STOP** if not: check `avecLicense.config` and the licence
   dates in Firebase.
2. `http://<site>/api/Test/Index` returns **401** (the old test endpoint is gone).
3. Open the sales list, a purchase, a warehouse document; save one manual sales document and one warehouse document.
4. Import one small real file of each type the client uses.
5. **Fiscalization** (not testable on our side): issue one e-invoice and, if they use them, one transport document
   (`Tipi = WTN`); check they reach the tax authority's **production** system and that the verification link / QR
   code on the printed invoice opens `efiskalizimi-app.tatime.gov.al` (not `...-test`). **STOP** and fix
   `avecLicense.config` (step 4.3) if not.
6. **Passwords**: change a user's password, log out and back in with the new one; if password history is on, reusing
   an old password must be refused; an existing user with an old password must still log in.
7. **Employees / payroll**: open an employee and the payroll list. Their data is encrypted with keys protected by the
   database master key. **Never run `docs/sql/recreate-employee-keys.sql` on the client database**: it would make
   their real employee data unreadable. If the database was moved to a new server and payroll fails at
   `OPEN SYMMETRIC KEY`, open the master key with its password and run
   `ALTER MASTER KEY ADD ENCRYPTION BY SERVICE MASTER KEY` instead.

## 7. First week

- Check `log\<date>.Error.txt` daily, and `log\app-lifetime.txt` for unexpected restarts.
- Deadlocks (should be none):
  ```sql
  SELECT COUNT(*) FROM sys.fn_xe_file_target_read_file('system_health*.xel', NULL, NULL, NULL)
  WHERE object_name = 'xml_deadlock_report';
  ```
- Ask users which screens are slow; note screen, filter and time.
- After at least 3–4 working days **without a SQL Server restart**, run
  `docs/sql/diagnostics/index-usage-trupimagazina.sql` and send the result back: it decides which unused indexes
  can be dropped (the next speed-up for every document save).

## 8. Rollback

- **Database scripts only**: `.\rollback-optimisation.ps1 -Server '<server\instance>' -Database '<db>'`. It runs
  the `NN-rollback-...sql` files from 26 down to 01, then 00, and stops at the first error. Each one puts back exactly
  what script 00 saved for it in that database. (02 only changes file-growth settings and is not undone.)
  00 saves the state at the first run of this version. If an earlier version of these scripts had already been run
  on that database (see the check in step 3), what 00 saves is the already optimised state; in that case run
  `rollback-optimisation.ps1` once **before** the first `apply-optimisation.ps1`: with nothing saved yet, each
  rollback uses its old text and returns the database to the original state first.
- **Everything**: stop the app pool, restore the site folder copy and the backup from step 4.2, start the app pool.
  Documents entered after the go-live would be lost with a full restore, so decide quickly.

## 9. Offsite backup (nightly, Google Cloud Storage)

Scripts: `tools\backup-offsite\`. Every night the server backs up the client databases, compresses them and uploads
them to a GCS bucket in Europe. The upload account can only **add and read** files: it cannot overwrite or delete them,
so ransomware or a mistake on the server cannot destroy the offsite copies. Old copies are removed by the bucket's
lifecycle rules. Once a month a second job downloads the latest copy, restores it under another name and checks it.

| What | Where / when |
|---|---|
| Daily copies | `gs://<bucket>/daily/<DB>/<DB>_<yyyy-MM-dd_HHmm>.bak.gz`, Nearline, deleted after 35 days |
| Monthly copies | same file on the 1st of the month under `monthly/<DB>/`, Coldline, deleted after 400 days |
| Nightly job | Task Scheduler `AVEC Backup Offsite`, 01:30, as SYSTEM (runs at next start-up if the PC was off) |
| Monthly check | Task Scheduler `AVEC Restore Verify`, day 5 at 03:00: restore as `verify_<DB>`, `DBCC CHECKDB`, compare table count, drop |
| Local files | `C:\ProgramData\AvecBackup\` (config, keys, `local\` last 2 days, `logs\`, `last-run.json`) |
| Alerts | Windows Event Log, Application, source `AvecBackup`: 1000/1100 OK, 1001/1101 failure |

How it works: `BACKUP DATABASE ... WITH COPY_ONLY, CHECKSUM` (does not disturb any other backup plan), then
`RESTORE VERIFYONLY`, then gzip (about 85% smaller; SQL Server Express has no backup compression), then
an upload through the GCS JSON API (`gcs-rest.ps1`, plain PowerShell: **no gcloud CLI on the client server**). Measured on DRAFT: 298 MB backup, 45 MB uploaded, 7 s; full restore + CHECKDB 10 s.
SQL Server Express has no SQL Agent, so Windows Task Scheduler runs the jobs. SQL Server cannot write to user folders
(access denied), which is why everything lives under `C:\ProgramData\AvecBackup` with Modify only for the SQL service
on `local\` and `verify\`.

### Setup (once per server)

1. **Bucket and accounts** (owner of the GCP project, on any PC with gcloud). One bucket per client, name must be
   globally unique, e.g. `avec-backup-<client>`:
   ```powershell
   gcloud auth login
   cd <repo>\tools\backup-offsite
   .\gcp-setup.ps1 -Project <gcp-project> -Bucket avec-backup-<client>
   ```
   It creates the bucket in `europe-west1` (Nearline default, uniform access, public access blocked), the lifecycle
   rules from `lifecycle.json`, `avec-backup-writer` (Storage Object Creator + Object Viewer on the bucket: `gcloud storage cp` reads the destination first) and `avec-backup-reader`
   (Storage Object Viewer), and writes `writer-key.json` / `reader-key.json` to `C:\ProgramData\AvecBackup`.
   If it ran on another PC, copy the two key files to that folder on the client server.
2. **Install** (on the client server, PowerShell **as administrator**; nothing else to install, gcloud is not needed there):
   ```powershell
   .\install-backup.ps1 -Bucket avec-backup-<client> -SqlInstance '<server\instance>' -SqlUser '<login>' -SqlPassword '<password>' -Databases <DB1>,<DB2>
   ```
   It copies the scripts to `C:\ProgramData\AvecBackup\scripts`, writes `config.json`, locks the folder to
   SYSTEM + Administrators, registers the Event Log source and the two scheduled tasks.
   `databases` in `config.json` can also be `["*"]` (all user databases, minus `exclude`).
3. **First run, now**: `Start-ScheduledTask 'AVEC Backup Offsite'`, wait, then check
   `C:\ProgramData\AvecBackup\last-run.json` (`"ok": true`) and the objects in the bucket
   (Cloud Console > Cloud Storage > the bucket, or `gcloud storage ls -l gs://<bucket>/daily/**` on a PC with gcloud).
4. **First check, now**: `Start-ScheduledTask 'AVEC Restore Verify'`, then read the newest
   `logs\restore-verify_*.txt`: every database must say `OK ... CHECKDB pa gabime`.

### Restore from the offsite copy

```powershell
# without gcloud: download the file from Cloud Console (Cloud Storage > bucket > daily/<DB>/), or on a PC with gcloud:
gcloud storage ls -l gs://<bucket>/daily/<DB>/          # pick the file
gcloud storage cp gs://<bucket>/daily/<DB>/<file>.bak.gz C:\ProgramData\AvecBackup\verify\
```
Unzip it (7-Zip opens `.gz` too):
```powershell
$i=[IO.File]::OpenRead('<file>.bak.gz'); $o=[IO.File]::Create('<file>.bak')
$g=New-Object IO.Compression.GZipStream($i,[IO.Compression.CompressionMode]::Decompress); $g.CopyTo($o); $o.Close(); $g.Close()
```
then `RESTORE DATABASE ... WITH MOVE ...` as usual. To test a file without touching the live database:
`restore-verify.ps1 -Databases <DB> -LocalFile <path>` (restores as `verify_<DB>`, checks, drops it).

### Watch

- Weekly: Event Viewer, Application, source `AvecBackup`, any 1001/1101 is a failed night / failed check.
- Cost (europe-west1): about 0.01 USD per GB per month for daily copies, 0.004 for monthly ones; a 1.5 GB
  compressed database is under 1 USD per month. Reading back Nearline/Coldline costs 0.01/0.02 USD per GB.
- Rotating a key: `gcloud iam service-accounts keys create` for the same account, replace the file, then
  `gcloud iam service-accounts keys delete` the old one.

## 10. Online releases and automatic updates

IIS cannot run a site from a URL: the site must be a folder on the server. So releases are published to a Google
Cloud Storage bucket and a small scheduled script on each client server downloads and installs them. Scripts:
`tools\release-online\`. Database scripts travel inside the package (`bin\db-upgrade\`, docs/upgrade-klienti.md) and
the updater runs the missing ones on every database of the server before switching the site, with a verified backup
first. `-Manual` (see below) is only for an exceptional release that must be installed by hand.

| What | Where / when |
|---|---|
| Bucket | `gs://avec-release-poss-66570` (europe-west1, Standard, private; separate from the backup bucket) |
| Packages | `releases/<version>/Avec-<version>.zip` + `release.json` (version, commit, SHA256, size, notes); never overwritten |
| Current version per channel | `kanalet/stable.json` (all clients), `kanalet/test.json` (only servers set to `"kanali": "test"`) |
| Version | `yyyy.MM.dd.HHmm-<commit>`, written into the package as `bin\avec-release.json` |
| Client access | service account `avec-release-reader` (Storage Object Viewer on that bucket only), **one key per client** |
| Client task | Task Scheduler `AVEC Perditesimi`, daily 02:30, as SYSTEM (before the 03:00 app-pool recycle) |
| Client files | `C:\ProgramData\AvecUpdate\` (config, key, `logs\`, `last-run.json`, `versione-te-refuzuara.json`) |
| Alerts | Event Log, Application, source `AvecUpdate`: 2000 updated, 2001 failed (site stayed on / went back to the old version), 2002 failed **and** the way back failed (check the site now) |
| Report | the licence app, tab Serverat, column **Versioni**: the version each site runs (sent by the site with the licence call) and the last nightly result (red when it failed); stored in `avecInstallations/{id}.appVersion` / `.lastUpdate`, written only on change |

The client server needs nothing extra: no gcloud, no open port. The script signs in to GCS with the key directly
(PowerShell 5.1, .NET 4.7) and only makes outgoing HTTPS requests to `oauth2.googleapis.com`,
`storage.googleapis.com` and the licence server (`AvecLicenseUrl`, for the database connections and the report).

### Publishing a release (development PC)

```powershell
gcloud auth login                                   # once, as owner of poss-66570
.\tools\release-online\gcp-setup-release.ps1        # once: bucket + avec-release-reader
.\tools\release-paketa.ps1 -Dalja C:\Users\CTS\Documents\PosiLagur\release-<date> -Publiko -Shenime 'what changed'
```
`-Publiko` refuses a working tree with uncommitted changes. To try a version on one server first:
`-Publiko -Kanali test`, then when it is good `.\tools\release-online\publiko-release.ps1 -Promovo <version>`
(makes it current in `stable`). The channel decides: `-Promovo <older version>` sends every client back to that
version on their next run. A release that needs database scripts first:
`publiko-release.ps1 -Zip <zip> -Manual -Shenime 'run docs/sql/...'`: the nightly task then only logs it; it is
installed by running `perditeso-avec.ps1` by hand after the scripts.

### Setting up a client server (once)

1. On the development PC: `.\tools\release-online\gcp-setup-release.ps1 -Klienti <Client>` writes
   `Documents\PosiLagur\celesat-release\release-reader-<Client>.json`. Put it into the client's package with the
   `tools\release-online` folder.
2. The site must already be installed from a package (section 5), so its `avecLicense.config` and `machineKey.config` exist.
3. On the client server, PowerShell **as administrator**, in the copied `release-online` folder:
   ```powershell
   .\install-perditesimi.ps1 -KeyFile .\release-reader-<Client>.json -Sajti C:\Sites\Avec -AppPool AvecPool -UrlKontrolli http://localhost/Prezantohu.aspx
   ```
   It ends by printing the installed and the available version; it fails if the key or bucket is wrong.
   `-UrlKontrolli` must open the login page on the server itself (use the site's real port/host name).
4. Then delete the key file from the copied folder (the installed copy is in `C:\ProgramData\AvecUpdate`, readable only
   by SYSTEM and Administrators).

### What an update does

`perditeso-avec.ps1` (nightly, or by hand as administrator):
1. reads `kanalet/<channel>.json`; same version as `bin\avec-release.json` of the site: nothing to do;
2. downloads the zip, checks size and SHA256, extracts it next to the site as `Avec-new-<version>` and checks it
   is a complete precompiled package of that version;
3. copies `machineKey.config`, `avecLicense.config` from the site into it (an old `connectionStrings.config` is no
   longer carried over); the package's
   `Web.config` is used (the server's own settings live in `avecLicense.config`, section 4.3);
4. if the package has `bin\db-upgrade\avec-db-upgrade.ps1`, asks the licence server for this server's databases (the same
   encrypted connections the site uses; nothing changes if it can't be reached);
5. puts `app_offline.htm` in the site, stops the app pool, runs the database upgrade on each database (verified COPY_ONLY
   backup first, only when scripts are missing; then only the missing scripts; log in `C:\ProgramData\Avec\db-upgrade\`),
   then **moves** (not copies, so it is instant) the client's folders
   `Arkiva`, `CUSTOMREPORTS`, `Import`, `log`, `App_Data`, `UploadFiles`, `AvecExport` into the new folder: a file the
   package also has stays the package's (e.g. `App_Data\MenuItems.xml`), everything else of the client moves;
6. renames `Avec` → `Avec-old-<old version>-<time>` and the new folder → `Avec` (IIS keeps the same path),
   deletes `Temporary ASP.NET Files\root\*`, starts the pool and opens `urlKontrolli` (up to 3 minutes);
7. if a database script fails or the page does not open with 200: stops the pool, puts the old folder and the client's
   folders back, **restores the upgraded databases from that backup** (the AVEC login needs `dbcreator`, which
   INSTALO-AVEC.bat grants; otherwise event 2002 and the old site runs on the upgraded database), starts the
   pool, writes event 2001 and adds the version to `versione-te-refuzuara.json` so it is not tried again every night
   (the next published version installs normally);
8. keeps the last 2 old folders (`mbajVersioneTeVjetra`), they hold no client data any more.

Users see the "po perditesohet" page for about a minute. Other switches: `-VetemKontrollo` (only shows the versions),
`-Detyro` (installs even a refused or `-Manual` version), `-Rikthe` (back to the newest `Avec-old-*` folder now;
the current version is marked refused; `-Rikthe` does not restore the database). `"versioniFiks": "<version>"` in `config.json` keeps a client on one version
(it installs that version, even if older, and ignores the channel) until it is emptied again.

### Watch

- Event Viewer, Application, source `AvecUpdate`; or `C:\ProgramData\AvecUpdate\last-run.json` and `logs\`.
- Cost: a ~100 MB package × number of clients downloads per release; storage ~0.02 USD per GB per month. Old releases
  are not deleted automatically (a client may be pinned to one): delete old `releases/<version>/` folders by hand.
- Revoking a client: `gcloud iam service-accounts keys list --iam-account avec-release-reader@poss-66570.iam.gserviceaccount.com`,
  then `keys delete` its key.
