/*
  DRAFT 21 (2026-11-30): pastrimi i te dhenave te provave para release-it 2026-11-30.
  DRAFT vendoset te cdo klient i ri, prandaj duhet te kete vetem konfigurimin: ndermarrjen AVEC, modelet
  M_DEFAULT / M_BUXHETOR / Mo-KS dhe perdoruesin konfig, pa asnje dokument, artikull, klient/furnitor, banke,
  magazine, punonjes, log apo gjendje integrimi.

  Fshin:
    1. te dhenat e provave te 26-27 nentorit: ARTTEST, KLTEST, FRTEST, BKTEST, MAGTEST, punonjesi test (me pagat,
       sigurimet, punesimin, banken dhe logun e tij), dokumentet e shitjes/blerjes, fletet kontabel, veprimet e bankes,
       historiket e tyre dhe gjendjet e klienteve te krijuara prej tyre. Ne DRAFT_2026-11-25_final keto tabela ishin bosh,
       prandaj fshihen te gjitha rreshtat; ne T_GJENDJEKF mbeten 6 rreshtat e vjeter (2010) te modelit;
    2. gjendjen e integrimit me Avec Manager (T_INTEGRIM_FIREBASE*): DRAFT ishte lidhur me kompanine e provave ne
       Firebase; klienti i ri lidhet me kompanine e vet kur aktivizohet integrimi (krijohet rreshti me sync te plote);
    3. favoritet e kryefaqes se konfig, logjet e veprimeve (T_LOGU) dhe hyrjet ne program (T_USERTRACK);
    4. rreshtat e buxhetit (T_BUXHETI) per klientet/furnitoret (lloji 4) dhe artikujt (lloji 6) qe nuk ekzistojne me.
  Konfigurimi mbetet: grupet e aktiveve te DRAFT 30 (kodifikimet AQT), numrat automatike (14), pasqyrat (optimizimi 35), T_OPTIMIZIM_* (rollback-et e optimizimeve).

  Pa rollback: kthimi behet vetem nga backup-i DRAFT_para_pastrimit_2026-11-30.bak.
  Run: sqlcmd -S localhost\HERACLES -d DRAFT -E -C -b -f 65001 -i 21-pastrimi-i-te-dhenave-test.sql
*/
SET XACT_ABORT ON;
SET NOCOUNT ON;
SET QUOTED_IDENTIFIER ON;   -- tabelat e dokumenteve kane indekse te filtruara

IF DB_NAME() <> N'DRAFT'
BEGIN
    RAISERROR('Ky skript eshte vetem per DRAFT (fshin te gjithe dokumentet dhe te dhenat baze).', 16, 1);
    RETURN;
END

BEGIN TRAN;

-- 2. integrimi me Avec Manager
DELETE dbo.T_INTEGRIM_FIREBASE_DOK;
DELETE dbo.T_INTEGRIM_FIREBASE_ENTITET;
DELETE dbo.T_INTEGRIM_FIREBASE_FSHIRJE;
DELETE dbo.T_INTEGRIM_FIREBASE;

-- 1. dokumentet (historiket, trupat, kokat)
DELETE dbo.T_TRUPISHITJEHISTORIK;
DELETE dbo.T_KOKASHITJEHISTORIK;
DELETE dbo.T_TRUPIMAGAZINAHISTORIK;
DELETE dbo.T_KOKAMAGAZINAHISTORIK;
DELETE dbo.T_TRUPIFLETEKONTABELHISTORIK;
DELETE dbo.T_KOKAFLETEKONTABELHISTORIK;
DELETE dbo.T_VEPRIMBANKATRUPI_HISTORIK;
DELETE dbo.T_VEPRIMBANKAKOKA_HISTORIK;
DELETE dbo.T_TRUPISHITJE;
DELETE dbo.T_KOKASHITJE;
DELETE dbo.T_TRUPIMAGAZINA;
DELETE dbo.T_KOKAMAGAZINA;
DELETE dbo.T_TRUPIFLETEKONTABEL;
DELETE dbo.T_KOKAFLETEKONTABEL;
DELETE dbo.T_VEPRIMBANKATRUPI;
DELETE dbo.T_VEPRIMBANKAKOKA;
DELETE dbo.T_GJENDJEKF WHERE IDKLIENTGJENDJEKF IS NOT NULL OR DTKRIJIMI >= '20260101';
DELETE dbo.T_GJENDJEARTIKULLI;

-- 1. punonjesit
DELETE dbo.T_PAGASHTESA;
DELETE dbo.T_KOMPONENTELISTPAGESEPUNONJES;
DELETE dbo.T_SKEMASIGURIMI;
DELETE dbo.T_BANKAPUNONJES;
DELETE dbo.T_PUNESIM;
DELETE dbo.T_LOGUPUNONJES;
DELETE dbo.T_PUNONJES;

-- 1. te dhenat baze (2026-12-02: edhe cmimet, kodifikimet dhe nivelet e cmimeve qe sjell sinkronizimi i POS-it)
DELETE dbo.T_DOKUMENTLIDHESTRUPI;          -- 2026-12-16: mandatet e provave (optimizimi 47)
DELETE dbo.T_DOKUMENTLIDHESKOKA;
DELETE dbo.T_CMIMARTIKULLI;
DELETE dbo.T_ARTIKULLI;
-- 2026-12-16: mbeten grupet e aktiveve (AQT) qe shton DRAFT 30 (te lidhura me standartin/llojin e amortizimit)
DELETE k FROM dbo.T_KODIFIKIMARTIKULLI k
WHERE NOT EXISTS (SELECT 1 FROM dbo.T_ASETE_LIDHJE_STANDART_STATUSMAG r WHERE r.IDKODIFIKIMARTIKULLI = k.IDKODIFIKIMI)
  AND NOT EXISTS (SELECT 1 FROM dbo.T_ASETE_LIDHJE_GRUP_LLOJAMORT l WHERE l.IDKONFIGURIMARTIKULLI = k.IDKODIFIKIMI);
DELETE dbo.T_KLIENTFURNITOR;
DELETE dbo.T_BANKA;
-- 2026-12-16: mbetet magazina e aktiveve (MAA) qe shton DRAFT 30 (ka historikun e statusit)
DELETE n FROM dbo.T_NJESIADMINISTRATIVE n
WHERE NOT EXISTS (SELECT 1 FROM dbo.T_ASETE_NJESIADMINISTRATIVE_HISTORIKU h WHERE h.ID_NJESI_ADMINISTRATIVE = n.IDNJESIADM);
DELETE dbo.T_DEGEADMINISTRATIVE;

-- 2026-12-16: provat e auditeve te 6-14 dhjetorit (POS -> FSHmag, administrimi, arka/banka, inventari)
IF OBJECT_ID(N'dbo.T_POS_SHITJE_KURSORI') IS NOT NULL EXEC (N'DELETE dbo.T_POS_SHITJE_KURSORI');
IF OBJECT_ID(N'dbo.T_POS_SHITJE') IS NOT NULL EXEC (N'DELETE dbo.T_POS_SHITJE');
DELETE dbo.T_NRAUTOMATIKFUNDITHISTORIK;   -- numeruesit e dokumenteve te provave; programi i krijon vete
DELETE dbo.T_NRAUTOMATIKFUNDIT;
DELETE dbo.T_WEBHOOKS;
DELETE t FROM dbo.T_AUTORIZIMTRUPI t JOIN dbo.T_AUTORIZIMKOKA k ON k.IDAUTORIZIMEKOKA = t.IDAUTORIZIMKOKA WHERE k.KODAUTORIZIME = N'ZZTEST';
DELETE dbo.T_AUTORIZIMKOKA WHERE KODAUTORIZIME = N'ZZTEST';
DELETE dbo.T_PERDORUESI_HISTORIKU;        -- historiku i ndryshimeve te perdoruesit konfig (fjalekalimet e provave)
DELETE dbo.T_NIVELCMIMI WHERE KODNIVELCMIMI NOT IN (N'1', N'2');   -- mbeten Niveli 1 / Niveli 2 i modeleve dhe AVEC

-- 3. favoritet dhe logjet
DELETE dbo.T_PERDORUES_FAVORITE;
DELETE dbo.T_LOGU;
DELETE dbo.T_USERTRACK;

-- 4. buxheti i entiteteve qe nuk ekzistojne
DELETE b FROM dbo.T_BUXHETI b
WHERE b.IDLLOJBUXHETI = 4 AND NOT EXISTS (SELECT 1 FROM dbo.T_KLIENTFURNITOR k WHERE k.IDKLIENTFURNITOR = b.IDLIDHESE);
DELETE b FROM dbo.T_BUXHETI b
WHERE b.IDLLOJBUXHETI = 6 AND NOT EXISTS (SELECT 1 FROM dbo.T_ARTIKULLI a WHERE a.IDARTIKULLI = b.IDLIDHESE);

COMMIT;
PRINT 'DRAFT 21: te dhenat e provave u fshine.';
