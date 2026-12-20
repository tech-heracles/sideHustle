# Upgrade i AVEC te Fatos Bregu (2026-12-20)

Nga versioni i 02.12.2026 (sajti `AlphaWeb`, lidhja me `connectionStrings.config`) te versioni i fundit
(sajti `Avec`, lidhja vetem nga licenca, emri AVEC kudo). Databaza `FatosBregu` ne `localhost\SQLEXPRESS` (SQL Server 2025).

Gjithcka eshte provuar ne PC-ne e zhvillimit mbi kopjen e backup-it te tij te 20.12.2026 11:28:
19 skriptet kaluan pa gabim (~1,5 min), skema doli e njejte me DRAFT, `DBCC CHECKDB` pa gabime, te dhenat e tij
(283 dokumente magazine, 293 fatura shitje, 576 flete kontabel, 213 artikuj, 12 kliente) te paprekura.

## Para se te shkosh

- Licenca ne Firebase eshte gati: aktive deri 03.05.2027, lidhja `localhost\SQLEXPRESS` / `FatosBregu` / login `AVEC`.
- Paketa ka sekrete (celesi i licences, fjalekalimet SQL): mbaje vetem ne USB / PosiLagur.

## Ne server (rreth 10 minuta, kur askush nuk punon)

1. Lajmero perdoruesit te dalin nga programi.
2. Kopjo dosjen e paketes ne server, p.sh. `C:\AvecUpgrade\` (jo ne Desktop/Documents: SQL Server s'mund te lexoje aty).
3. Kliko me te djathten **`UPGRADE.bat` > Run as administrator**. Skripti ben vete, me rradhe:
   1. ndalon app pool-in e AVEC;
   2. **backup te plote** te `FatosBregu` (me `RESTORE VERIFYONLY`) ne dosjen e backup-eve te SQL Server-it
      (`...\MSSQL17.SQLEXPRESS\MSSQL\Backup\FatosBregu_para_upgrade_<data>.bak`). Pa backup te verifikuar nuk vazhdon;
   3. 19 skriptet e databazes (rreshti `ok` per secilin; ndalon te gabimi i pare);
   4. login-i SQL `AVEC` me fjalekalimin e licences dhe `db_owner` ne `FatosBregu`;
   5. sajti: dosja e vjeter behet `C:\Sites\AlphaWeb-old-<data>` (backup-i i sajtit), i riu shkon ne `C:\Sites\Avec`,
      sajti/pool-i ne IIS quhen `Avec` / `AvecPool` (porta mbetet e njejta), merr `avecLicense.config`,
      `machineKey.config`, `Arkiva`, `CUSTOMREPORTS`, `Import`, `log`, `App_Data`, `UploadFiles` dhe eksportet nga i vjetri,
      kalon adresat e fiskalizimit te prodhimit (nese i kishte ne Web.config) ne `avecLicense.config`, enkripton sekretet,
      fshin `Temporary ASP.NET Files`, vendos keep-warm dhe hap faqen e hyrjes.
   Ne fund duhet te dale `GATI` me te gjelber. Log-et mbeten ne dosjen e paketes (`upgrade-*.log`).
4. Kontrollo ne shfletues (`http://localhost:<porta>/`):
   - hyrja me `konfig`, kompania **Fatos Bregu**, ndermarrja AVEC;
   - hap listen e faturave te shitjes, nje dokument magazine dhe nje raport (p.sh. Gjendja e magazines);
   - ruaj nje fature prove si draft dhe fshije;
   - nese fiskalizon: nje fature e fiskalizuar duhet te shkoje ne prodhim (linku i QR hap `efiskalizimi-app.tatime.gov.al`, jo `-test`).
5. Backup-i offsite (detyra `AVEC Backup Offsite`) nuk ndryshon: punon me login-in `sa` si me pare.

## Nese dicka nuk shkon

- **Gabim te databaza** (hapi 3): sajti i vjeter nuk eshte prekur ende. Dergom log-un `db-upgrade\upgrade-*.log`.
  Pas rregullimit rinis vetem pjesen qe mbeti:
  `UPGRADE.bat -NgaSkripti <skedari qe deshtoi>` (backup-i nuk merret perseri; vazhdon me sajtin ne fund).
  Kthimi i databazes: `RESTORE DATABASE FatosBregu FROM DISK = N'<backup-i i hapit 3.2>' WITH REPLACE` (pool-i i ndalur).
- **Windows authentication nuk eshte sysadmin**: skripti perdor vete login-in `sa` te konfigurimit te vjeter
  (`konfigurimi\sql-admin.txt`). Nese sa ka fjalekalim tjeter: `UPGRADE.bat -SqlUser sa -SqlPass <fjalekalimi>`.
- **Faqja nuk hapet pas upgrade-it**: shiko `C:\Sites\Avec\log\<data>.Error.txt`. Kthimi i plote: ndalo `AvecPool`,
  riemerto `C:\Sites\Avec` (p.sh. `Avec-deshtuar`), riemerto `C:\Sites\AlphaWeb-old-<data>` ne `C:\Sites\Avec`, rikthe
  databazen nga backup-i i hapit 3.2 dhe nis pool-in. (Sajti i vjeter punon me `connectionStrings.config`, qe eshte ne ate dosje.)
- **"Login failed for user AVEC"**: rinis `UPGRADE.bat -VetemDb` (rivendos fjalekalimin e AVEC) dhe kontrollo qe
  SQL Server pranon "SQL Server and Windows Authentication mode".

## Cfare ndryshon ne databaze

| # | Skripti | Cfare ben |
|---|---------|-----------|
| 01 | opt 46 | indeksi i te drejtave te roleve pa filter (krijimi i roleve/ndermarrjeve nuk deshton me) |
| 02-03 | draft 22, 23 | integrimi me disa kompani POS, shitjet e AVEC POS (tabelat T_POS_SHITJE), normat e TVSH-se 0/6/10/21% |
| 04-06 | draft 24-26 | limitet e klienteve te seed-it, faqja Konfigurime Email kthehet, pastrimi i ~154 mije te drejtave/roleve/licencave jetime |
| 07-09 | draft 27-29 | numra automatike per anullime/urdhra pagese, heqja e mbetjeve Vodafone ne arke, dizajnet e urdher-pagesave |
| 10-11 | draft 30-31 | te dhenat baze per aktivet (9 grupe AQT, rregulla amortizimi, magazina MAA, numra automatike), numeruesit e arkes |
| 12-13 | draft 32-33 | heqja e T_TEST dhe e dy raporteve GIS |
| 14-16 | draft 34-36 | licenca vetem ne Firebase (44 procedura pa filter IDLICENCA), konfig me te drejta te plota, rolet jetime |
| 17 | draft 37 | emri Avec ne skeme (VersioniAlphaWeb -> VersioniAvec, ARTKOD_ALPHAWEB -> ARTKOD_AVEC) |
| 18-19 | opt 47, 48 | mandati merr emrin e klientit, raporti Gjendja e magazines nuk del me bosh |
