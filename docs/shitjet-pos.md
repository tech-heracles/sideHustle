# Shitjet e AVEC POS në AVEC Accounting (FSHmag)

Specifikimi i integrimit (2026-12-04). Pjesa në Firebase është gati në `manager-backend` (main 9c80450, 33de1c2).
Vendimet e Alkidit janë në fund.

## 1. Rrjedha

1. POS mbyll një shitje (`invoices`, `tickets` me `status=completed`) ose bën një kthim (`returns`).
2. Trigger-at `avecSalesOnInvoice/OnTicket/OnReturn` shkruajnë 1 dokument të normalizuar te
   `companies/{posCompanyId}/AVEC_SALES/{buId}_{koleksioni}_{docId}`, vetëm kur
   `companies/{id}.avecSales.enabled == true` dhe shitja është nga `avecSales.startDate`. Fatura elektronike
   dërgohet vetëm kur ka EIC. Dokumentet fshihen vetë pas 45 ditësh.
3. Serveri AVEC (agjenti `ShitjetPos`) i tërheq çdo `intervalMin` minuta (default 10) nga `avecSales`, i fut në
   radhën SQL `T_POS_SHITJE` dhe i regjistron si FSHmag me status 1 (dokument magazine FDS + kontabilizim FKS).
4. Gjendja e radhës raportohet te app-i i licencave (`salesStatus` te `avecLicenses`).

Gjithçka konfigurohet te app-i i licencave (AVEC Control, https://avec-licencat.web.app), skeda
"Integrimi i POS-it" e klientit. Asnjë konfigurim në Accounting.

## 2. Kontrata me Firebase

### avecLicenses (ekzistues, i zgjeruar)

Përgjigja ka edhe `integrations`:

```json
{ "companies": [...],
  "integrations": [{
    "companyId": "POS1", "name": "Bar Bleta", "accountingId": "<id i licences ne companies>", "active": true,
    "masterData": { "enabled": true, "companyCode": "AVEC" },
    "sales": { "enabled": true, "mode": "analytic|daily", "intervalMin": 10, "startDate": "ISO|null",
               "targets": [{ "companyCode": "AVEC", "filter": "all|fiscal" }] } }] }
```

- `accountingId` = licenca (databaza) ku ndodhen ndërmarrjet; lidhja SQL merret nga ajo licencë.
- Disa kompani POS mund të kenë të njëjtin `accountingId` me `masterData.companyCode` të ndryshme.
- Një kompani POS mund të ketë disa `targets`; `filter: "fiscal"` = vetëm faturat me IIC.
- Kur një licencë ka `companyCode` dhe asnjë integrim nuk ka `companyId == licenca.Id`, sillu si më parë
  (integrim i vjetër vetëm për të dhënat bazë, kompania POS = licenca).

Kërkesa mund të ketë edhe `salesStatus` (dërgohet bashkë me `usage`, jo më shpesh se çdo 30 min):

```json
"salesStatus": { "POS1": { "pending": 0, "errors": 1, "lastError": "Artikulli X mungon",
                           "lastImportAt": "ISO", "lastPullAt": "ISO" } }
```

### avecSales (i ri)

`POST <AvecLicenseUrl me avecLicenses -> avecSales>`, header `X-Avec-Key`:

```json
{ "installationId": "...", "companyId": "POS1", "action": "pull",
  "after": { "seq": "1796421600.123456789", "id": "BU1_tickets_abc" }, "limit": 200 }
```

Përgjigja: `{ "docs": [{ "id", "seq", "data" }], "more": true|false }`. Pa `after` = nga fillimi. Kursori ruhet
në databazë pasi dokumentet janë futur në radhë (në të njëjtin transaksion). 403 = shitjet nuk janë aktive.

`data` (datat ISO UTC):

| Fusha | Përshkrimi |
| --- | --- |
| kind | `sale` ose `return` |
| buId, source, sourceId | njësia, koleksioni (`invoices`/`tickets`/`returns`), id-ja në POS |
| date | mbyllja e shitjes (ose krijimi i kthimit) |
| customerCode | kodi i klientit në Accounting (mund të jetë bosh) |
| buyer | `{ nipt, name, address, town, country }` për faturë B2B, ose null |
| locationCode | kodi i magazinës |
| operatorUid, operatorName, shiftId | operatori dhe turni |
| paymentMethod | `cash`, `card`, `bank_transfer`, `cheque`, `voucher`, `compensation`, `other` |
| note | shënim i faturës |
| discountType, discountValue | zbritja e faturës (`percent`/`value`), e aplikuar pas zbritjeve të rreshtave |
| lines[] | `{ itemCode, description, qty, unitPrice (me TVSH), vatCode, vatPercent, discountType, discountValue, total (me TVSH, pas zbritjes së rreshtit) }` |
| total | totali me TVSH pas të gjitha zbritjeve (për kthimin: shuma e kthyer) |
| fiscal | `{ iic, fic, invoiceNumber, eic, invoiceType, link }` ose null |
| nonFiscal | true kur shitja s'është fiskalizuar |
| returnOf | për kthim: `{ source, sourceId }` e shitjes origjinale |
| isFullReturn, reasonCode | për kthim |

`vatPercent` = përqindja e vërtetë e artikullit (p.sh. 21% nga janari 2027, që easyPos e fiskalizon ende si B). Kur
mungon (rreshta të vjetër, ose kthime pa të), përdoret `vatCode` (easyPos): A = 0%, B = 20%, C = 0% (i përjashtuar),
D = 10%, E = 6%, tjetër/bosh = 20%. Për një kthim pa TVSH në rresht merret TVSH-ja e rreshtit origjinal.

## 3. Regjistrimi në Accounting

- **Radha** `T_POS_SHITJE`: një rresht për çdo (kompani POS, dokument, ndërmarrje target). Çelës unik
  `(FBCOMPANYID, DOCID, NDERMARRJEKODI)`: asnjë dublikatë. Targetet me `filter=fiscal` nuk marrin shitjet
  jo-fiskale. Statuset: 0 në pritje, 1 regjistruar, 2 me gabim, 3 e anashkaluar, 4 pret mbylljen e ditës.
- **Kursori** për kompani POS: `T_POS_SHITJE_KURSORI (FBCOMPANYID, SEQ, DOCID)`.
- **Analitike**: një FSHmag për çdo shitje. **Përmbledhëse ditore**: pasi mbyllet dita (ora e Shqipërisë),
  një FSHmag për (ndërmarrje, ditë, klient, operator), rreshtat bashkohen sipas artikullit, çmimit dhe TVSH-së.
- **Statusi 1 direkt** (jo Draft, pavarësisht SDI te FSHmag): krijohet FDS (me daljen e përbërësve të recetës,
  KLASA = 4, T_ARTIKULLIPERBERES) dhe FKS.
- **Pa kontroll gjendjeje**: flamur në kod që kalon edhe kontrollin te `clsKokaMagazina.ruajMagazina` (KGJA),
  vetëm për këto regjistrime. Faturat e hedhura me dorë vazhdojnë me kontrollin si sot.
- **Klienti**: `buyer.nipt` → klienti me atë NIPT (LLOJIKF = 1); nëse s'ekziston krijohet automatikisht
  (emri, NIPT, adresa, qyteti, llogaria si te PAKICE). `customerCode` → klienti me atë kod.
  Bosh → `PAKICE`.
- **Artikulli**: `itemCode` (pa dallim shkronjash). **Magazina**: `locationCode`.
- **TVSH**: `vatPercent` (ose shkronja → përqindja) → `T_TAKSAT` i ndërmarrjes me atë përqindje. Çmimi ruhet pa TVSH.
  Zbritja e faturës shpërndahet proporcionalisht në rreshta; totali me TVSH = `total` i POS-it
  (diferenca e rrumbullakimit në rreshtin e fundit).
- **Pagesa**: `cash` → arka e ndërmarrjes (T_BANKA LLOJARKABANKA = 0), mënyra 8, fatura e paguar;
  `card` → banka (LLOJARKABANKA = 1), mënyra 9; të tjerat → 0 (detyrim). Pa arkë/bankë: fatura mbetet detyrim.
- **Numri**: numri automatik i FSH-së. Numri fiskal i POS-it → NrSerial. IIC/NIVF(FIC)/EIC ruhen, pa
  fiskalizim nga Accounting. Operatori → shënim.
- **Kthimi**: FSHmag kthimi i lidhur me origjinalen (IDTRUPIKTHIMI, NIVFKTHIM, dokumenti lidhës DL), si te
  ekrani "kthim". Në mënyrën ditore kthimet bëhen një dokument kthimi për (ndërmarrje, ditë, klient, operator).
- **Data**: data e shitjes në orën e Shqipërisë. Asnjëherë nuk ndryshohet automatikisht.

## 4. Gabimet

- Kalimtare (deadlock, timeout, rrjeti): riprovim me 1, 5, 30 min.
- Të përhershme (artikull/klient/magazinë/TVSH që mungon, periudhë e mbyllur): status 2 me mesazh në shqip;
  riprovohen çdo orë automatikisht dhe me butonin "Riprovo".
- Asnjë gabim nuk e ndal pjesën tjetër të radhës.

## 5. Vendimet (Alkid, 2026-12-04)

1. Opsioni B; intervali i konfigurueshëm te app-i i licencave, default 10 min.
2. Analitike (default) ose përmbledhëse ditore (klient + operator), e konfigurueshme.
3. Numri i dokumentit: numri automatik i FSH-së, numri fiskal në serial.
4. Data e fillimit: dita e aktivizimit; historiku me buton ("Merr historikun").
5. Pa kontroll gjendjeje; dalja e recetës dhe klienti automatik duhet të punojnë saktë.
6. Disa kompani POS → ndërmarrje të ndryshme të së njëjtës databazë; një kompani POS → 2 ndërmarrje, secila me
   filtër "të gjitha" ose "vetëm fiskale". Gjithçka nga app-i i licencave.
