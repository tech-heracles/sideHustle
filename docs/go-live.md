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
| Builds the precompiled release package (publish + aspnet_compiler + zip) | `tools/release-paketa.ps1` |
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
3. **Prepare the site package**: copy `C:\Sites\AlphaWeb` (the local site, already on this build) to a USB drive or
   share, **without** `log\`, `App_Data\`, `Arkiva\`, `CUSTOMREPORTS\`, `Import\`, `connectionStrings.config`,
   `avecLicense.config` and `machineKey.config`. Those are server-specific or hold the client's own files (photo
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
3. **Windows / IIS**: .NET Framework 4.7.1+, DevExpress 18.2.7 in the GAC (as on the current server).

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

The package (`AlphaWeb-release-<date>.zip`, built with `tools\release-paketa.ps1`) is **precompiled**: every page,
control, theme and `Global.asax` is already compiled into `bin\App_*.dll`, the `.aspx` files are only markers
(`PrecompiledApp.config`, `updatable="false"`). The server compiles nothing: the first request after the start only
loads the DLLs (~30 s once on a new server, ~8 s after later restarts), then each page opens in 1–5 s the first time.
Consequences: (a) the package must be installed **whole** into an empty folder, never copied over an older site
(old `.aspx` files left behind would not run); (b) later updates are always a whole new package, never single
`.aspx`/`.js` files and never `tools\deploy-local.ps1` (that is for the development server only).

1. Stop the app pool.
2. Rename the current site folder (e.g. `AlphaWeb` → `AlphaWeb-old-<date>`): it is the backup and the way back.
3. Extract the zip so that its `AlphaWeb` folder becomes the site folder (same path as before, so IIS needs no change).
4. From the old folder copy into the new one: `connectionStrings.config` (connection string must keep
   `Max pool size=200`), `machineKey.config`, `avecLicense.config` (with the production settings from step 4.3),
   and the folders `Arkiva`, `CUSTOMREPORTS`, `Import`, `log`, `App_Data`,
   `UploadFiles`, `AlphaWebExport`. If the site has no `avecLicense.config` yet, create it from
   `avecLicense.example.config` with the installation id/key from step 1.4 and the production settings from step 4.3.
   Keep the package's `Web.config`: the server's own settings live in `avecLicense.config` (step 4.3).
5. **Delete the old compiled copies** of the site (as administrator, with the app pool stopped): the folder
   `C:\Windows\Microsoft.NET\Framework64\v4.0.30319\Temporary ASP.NET Files\root\<folder of this site>` (or all of
   `root\*` if this server runs only AVEC). Otherwise ASP.NET can keep serving the old theme (seen in testing: a
   stylesheet of the old version was still linked and gave 404).
6. App pool: 64-bit (32-bit applications **off**). Run `tools\iis-keep-warm.ps1` as administrator (pool name in
   the script is `AlphaWebPool`; change it if theirs differs): idle timeout 0, AlwaysRunning, recycle at 03:00.
7. Start the app pool and open the login page once (~30 s the very first time). Way back if anything is wrong:
   stop the pool, rename the folders back, start the pool.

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
