# Instalimi i AVEC te klienti me nje bat (INSTALO-AVEC.bat)

## Para (ne zyre, Claude)
Alkid jep: serverin (instanca SQL nese ekziston + user/pass admin), licencen Accounting (instalimi + licenca ne
app-in e licencave, me `instance`/`database` qe do kete serveri) dhe, per klient me Alpha te vjeter, databazen e tij.
Claude pergatit:
- databazen: DRAFT i paster, ose databaza e klientit e pershtatur me skriptet `docs/sql/draft` + `optimisation`
  (backup nga nje SQL jo me i ri se ai i klientit);
- `avecLicense.config` (pa dpapi) + `machineKey.config`;
- bucket-in e backup-it dhe celesat: `tools\backup-offsite\gcp-setup.ps1 -Project poss-66570 -Bucket avec-backup-<klienti> -SaPrefix avec-bk-<klienti> -KeyDir <dosje>`;
- paketen: `tools\klient-paketa.ps1` (sajti i kompiluar, Avec.exe, db, SQL Server 2025 Express, WebView2, backup, instaluesi) + zip.

## Te klienti (Alkid)
1. Kopjo dosjen `AVEC-<Klienti>-<data>` te `C:\Sites\`.
2. Nis `INSTALO-AVEC.bat` (pranon UAC). Ai:
   IIS + ASP.NET 4.8 nese mungojne -> SQL Server 2025 Express `localhost\AVEC` nese instanca mungon -> login AVEC ->
   restore i databazes vetem nese nuk ekziston -> sajti `Avec`/pool `AvecPool` (krijohet, ose kalon ne dosjen e re
   duke marre sekretet dhe dosjet e te dhenave nga e vjetra) -> keep-warm, firewall, sekretet DPAPI -> backup i natës ne
   bucket + i pari menjehere -> shkurtorja "AVEC Accounting" (Avec.exe) -> kontrolli i faqes se hyrjes.
3. Login prove ne `http://localhost:8080/`.

Log: `C:\Sites\AVEC-<Klienti>-<data>\instalo-<data>.log`. Ne gabim nuk fshihet asgje: rregullo shkakun dhe nise perseri.
Nje perditesim i ri = paketa e re ne `C:\Sites\` + INSTALO-AVEC.bat (databaza ekzistuese nuk preket; sajti kalon ne dosjen e re;
kthimi mbrapa = nis INSTALO-AVEC.bat te paketa e meparshme).
