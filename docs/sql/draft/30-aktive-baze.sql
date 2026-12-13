-- 30: te dhenat baze per aktivet afatgjata (amortizimin) te ndermarrjes AVEC ne DRAFT (2026-12-13)
-- Pa keto nje klient i ri nuk mund te amortizonte: nuk kishte magazine aktivesh ("nuk ka status magazine"),
-- grupe AQT dhe rregulla amortizimi, dhe numri i dokumenteve te amortizimit shkruhej me dore.
--  1. 9 grupe AQT sipas planit kontabel shqiptar (si te klientet reale), secili me llogarite dhe normen e vet
--  2. rregulla amortizimi per secilin grup: nga dita e fundit e muajit, llogaritet vetem ne statusin "Aktive"
--  3. magazina MAA "Magazina e aktiveve" (vetem per artikuj afatgjate), statusi "Aktive" nga 01/01/2000
--  4. numer automatik per amortizimet (FA...) dhe per amortizimin fillestar/rivleresimet (FAF.../FRA...)
-- Rollback: 30-rollback-aktive-baze.sql
SET NOCOUNT ON;
SET XACT_ABORT ON;
BEGIN TRAN;

DECLARE @nd INT = (SELECT IDNDERMARJE FROM T_NDERMARJE WHERE NDERMARJEKODI = 'AVEC');
DECLARE @perdoruesi INT = 14469;   -- konfig
DECLARE @standarti INT = (SELECT MIN(ID_STANDARTI) FROM T_ASETE_STANDART_AMORT WHERE IDNDERMARJE = @nd AND IDSTATUSDOK = 1);
DECLARE @konfigRAM INT = (SELECT IDKONFIGAMBJENTE FROM T_KONFIGAMBJENTE WHERE IDNDERMARJE = @nd AND KODKONFIGAMBJENTE = 'RAM');
DECLARE @aktive INT = (SELECT ID_STATUS_MAGAZINE FROM T_ASETE_STATUS_MAGAZINE WHERE IDNDERMARRJE = @nd AND EMERTIMI = 'Aktive');
IF @standarti IS NULL OR @konfigRAM IS NULL OR @aktive IS NULL
    THROW 50000, 'AVEC nuk ka standart, konfigurim RAM ose status magazine Aktive', 1;

-- 1. grupet: llojamortizimi 1 = pa amortizim, 2 = linear, 3 = mbi vleren e mbetur
DECLARE @grupe TABLE (kodi VARCHAR(20), emri VARCHAR(100), inventari VARCHAR(20), amortizimi VARCHAR(20),
                      shpenzimi VARCHAR(20), shitje VARCHAR(20), vlere VARCHAR(20), lloj INT, norma DECIMAL(18,10));
INSERT INTO @grupe VALUES
 ('TO',   'Toka',                                '211',  '2811',  '6811',  '77211',  '67211',  1,  0),
 ('N',    'Ndertesa',                            '212',  '2812',  '6812',  '77212',  '67212',  2,  5),
 ('I',    'Instalime e pajisje',                 '213',  '2813',  '6813',  '77213',  '67213',  3, 20),
 ('T',    'Mjete transporti',                    '215',  '2815',  '6815',  '77215',  '67215',  3, 20),
 ('TJ',   'Mjete transporti jashte perdorimit',  '215',  '2815',  '6815',  '77215',  '67215',  1,  0),
 ('P',    'Mobilje e pajisje',                   '2181', '28181', '68181', '772181', '672181', 3, 20),
 ('PI',   'Pajisje informatike',                 '2182', '28182', '68182', '772182', '672182', 3, 20),
 ('TT',   'Te tjera AAGJ materiale',             '2188', '28188', '68188', '772188', '672188', 3, 20),
 ('TTJM', 'Te tjera AAGJ jo materiale',          '208',  '2808',  '6808',  '77208',  '67208',  3, 10);

DECLARE @neproces INT = (SELECT IDLLOGARI FROM T_LLOGARI WHERE IDNDERMARJE = @nd AND NRLLOGARI = '231');

INSERT INTO T_KODIFIKIMARTIKULLI (KODKODIFIKIMI, PERSHKRIMKODIFIKIMI, IDPRINDI, NIVELKODIFIKIMI, IDPERDORUESI, IDNDERMARJE,
       IDSTATUSDOK, DTKRIJIMI, LLOJKODIFIKIMI, IDLLOGARIVLERE, IDLLOGARISHITJE, IDLLOGARIINVENTARI, IDLLOGARISHPENZIMI,
       IDLLOGARINEPROCES, IDLLOGARIAMORTIZIMI, LLOJARTIKULLI)
SELECT g.kodi, g.emri, NULL, 1, @perdoruesi, @nd, 1, GETDATE(), 1,
       (SELECT IDLLOGARI FROM T_LLOGARI WHERE IDNDERMARJE = @nd AND NRLLOGARI = g.vlere),
       (SELECT IDLLOGARI FROM T_LLOGARI WHERE IDNDERMARJE = @nd AND NRLLOGARI = g.shitje),
       (SELECT IDLLOGARI FROM T_LLOGARI WHERE IDNDERMARJE = @nd AND NRLLOGARI = g.inventari),
       (SELECT IDLLOGARI FROM T_LLOGARI WHERE IDNDERMARJE = @nd AND NRLLOGARI = g.shpenzimi),
       @neproces,
       (SELECT IDLLOGARI FROM T_LLOGARI WHERE IDNDERMARJE = @nd AND NRLLOGARI = g.amortizimi),
       1
FROM @grupe g
WHERE NOT EXISTS (SELECT 1 FROM T_KODIFIKIMARTIKULLI k WHERE k.IDNDERMARJE = @nd AND k.KODKODIFIKIMI = g.kodi);
PRINT 'Grupe AQT: ' + CAST(@@ROWCOUNT AS VARCHAR);

-- secili grup lidhet me skemen kontabel te aktiveve me te njejtin kod (TJ perdor skemen e mjeteve te transportit)
UPDATE k SET k.IDSKEMAKONTABEL = s.IDSKEMAKONTABILITETIARTIKULLI
FROM T_KODIFIKIMARTIKULLI k
JOIN @grupe g ON g.kodi = k.KODKODIFIKIMI
JOIN T_SKEMAKONTABILITETIARTIKULLI s ON s.IDNDERMARJE = @nd AND s.LLOJIART = 1
     AND s.KODISKEMAKONTABILITETIARTIKULLI = CASE g.kodi WHEN 'TJ' THEN 'T' ELSE g.kodi END
WHERE k.IDNDERMARJE = @nd AND k.LLOJARTIKULLI = 1 AND k.IDSKEMAKONTABEL IS NULL;
PRINT 'Grupe te lidhura me skemen kontabel: ' + CAST(@@ROWCOUNT AS VARCHAR);

-- seriali i aktivit gjenerohet nga formati i grupit (pa te hyrja deshton me "Nuk ka numer automatik aktiv per serialet")
UPDATE k SET k.IDFORMATISERIALIT = (SELECT MIN(IDNRAUTOM) FROM T_NRAUTOM WHERE IDNDERMARJE = @nd AND KATEGORIA = 19 AND IDSTATUSDOK = 1)
FROM T_KODIFIKIMARTIKULLI k
JOIN @grupe g ON g.kodi = k.KODKODIFIKIMI
WHERE k.IDNDERMARJE = @nd AND k.LLOJARTIKULLI = 1 AND k.IDFORMATISERIALIT IS NULL;
PRINT 'Grupe me format seriali: ' + CAST(@@ROWCOUNT AS VARCHAR);

INSERT INTO T_ASETE_LIDHJE_GRUP_LLOJAMORT (IDKONFIGURIMARTIKULLI, IDLLOJAMORTIZIMI, IDSTANDARTAMORT, NORMEMAGAZINE, NORMA,
       IDSTATUSDOK, IDNDERMARJE, IDPERDORUESI, IDKRIJUESI, DTKRIJIMI)
SELECT k.IDKODIFIKIMI, g.lloj, @standarti, 0, g.norma, 1, @nd, @perdoruesi, @perdoruesi, GETDATE()
FROM @grupe g
JOIN T_KODIFIKIMARTIKULLI k ON k.IDNDERMARJE = @nd AND k.KODKODIFIKIMI = g.kodi AND k.LLOJARTIKULLI = 1
WHERE NOT EXISTS (SELECT 1 FROM T_ASETE_LIDHJE_GRUP_LLOJAMORT l WHERE l.IDKONFIGURIMARTIKULLI = k.IDKODIFIKIMI);
PRINT 'Lloje amortizimi per grupet: ' + CAST(@@ROWCOUNT AS VARCHAR);

-- 2. rregullat: fillimi dhe mbarimi = dita e fundit e muajit korrent (4/9), si te klientet reale
INSERT INTO T_ASETE_LIDHJE_STANDART_STATUSMAG (IDSTANDARTI, IDKODIFIKIMARTIKULLI, IDKONFIG, IDFILLIMIAMORTIZIMMUJOR,
       IDMBARIMAMORTIZMIMUJOR, PERFSHIHET_DITA_PARE, KONTABILIZIM, IDNDERMARRJE, IDSTATUSDOK, DTKRIJIMI, IDPERDORUESI, IDKRIJUESI)
SELECT @standarti, k.IDKODIFIKIMI, @konfigRAM, 4, 9, 0, 1, @nd, 1, GETDATE(), @perdoruesi, @perdoruesi
FROM @grupe g
JOIN T_KODIFIKIMARTIKULLI k ON k.IDNDERMARJE = @nd AND k.KODKODIFIKIMI = g.kodi AND k.LLOJARTIKULLI = 1
WHERE NOT EXISTS (SELECT 1 FROM T_ASETE_LIDHJE_STANDART_STATUSMAG r WHERE r.IDNDERMARRJE = @nd AND r.IDKODIFIKIMARTIKULLI = k.IDKODIFIKIMI);
PRINT 'Rregulla amortizimi: ' + CAST(@@ROWCOUNT AS VARCHAR);

INSERT INTO T_ASETE_LIDHJE_STANDART_STATUSMAG_TRUPI (ID_KOKA_STAND_STATUS, IDSTATUSMAGAZINE, LLOGARIT_AMORTIZIM, FILLO_AMORTIZIM_PAS)
SELECT r.ID_STANDART_STATUSMAG, s.ID_STATUS_MAGAZINE, CASE WHEN s.ID_STATUS_MAGAZINE = @aktive THEN 1 ELSE 0 END, 0
FROM T_ASETE_LIDHJE_STANDART_STATUSMAG r
JOIN T_ASETE_STATUS_MAGAZINE s ON s.IDNDERMARRJE = @nd
WHERE r.IDNDERMARRJE = @nd
  AND NOT EXISTS (SELECT 1 FROM T_ASETE_LIDHJE_STANDART_STATUSMAG_TRUPI t WHERE t.ID_KOKA_STAND_STATUS = r.ID_STANDART_STATUSMAG);
PRINT 'Statuse ne rregulla: ' + CAST(@@ROWCOUNT AS VARCHAR);

-- 3. magazina e aktiveve (IDLLOJMAGAZINE 2 = per artikujt afatgjate), e njejta strukture si magazina kryesore
IF NOT EXISTS (SELECT 1 FROM T_NJESIADMINISTRATIVE WHERE IDNDERMARJE = @nd AND KODI = 'MAA')
BEGIN
    DECLARE @burimi INT = (SELECT MIN(IDNJESIADM) FROM T_NJESIADMINISTRATIVE WHERE IDNDERMARJE = @nd AND IDLLOJMAGAZINE = 1);
    SELECT * INTO #mag FROM T_NJESIADMINISTRATIVE WHERE IDNJESIADM = @burimi;
    ALTER TABLE #mag DROP COLUMN IDNJESIADM;
    UPDATE #mag SET KODI = 'MAA', PERSHKRIMI = 'Magazina e aktiveve', IDLLOJMAGAZINE = 2, ID_STATUS_NJESIADMIN = @aktive,
                    DATA_NDRYSHIM_STATUS = '2000-01-01', ID_HISTORIK_FUNDIT = NULL, SHENIME = '', DATEREGJISTRIMI = GETDATE(),
                    DTKRIJIMI = GETDATE(), DTMODIFIKIMI = NULL, IDPERDORUESI = @perdoruesi;
    INSERT INTO T_NJESIADMINISTRATIVE SELECT * FROM #mag;
    DECLARE @mag INT = SCOPE_IDENTITY();
    DROP TABLE #mag;

    INSERT INTO T_ASETE_NJESIADMINISTRATIVE_HISTORIKU (ID_NJESI_ADMINISTRATIVE, ID_STATUS_MAGAZINE, DATA_STATUSIT, IDSTATUSDOK,
           IDPERDORUESI, IDKRIJUESI, DTKRIJIMI)
    VALUES (@mag, @aktive, '2000-01-01', 1, @perdoruesi, @perdoruesi, GETDATE());
    UPDATE T_NJESIADMINISTRATIVE SET ID_HISTORIK_FUNDIT = SCOPE_IDENTITY() WHERE IDNJESIADM = @mag;
    PRINT 'Magazina MAA: ' + CAST(@mag AS VARCHAR);
END

-- 4. numrat automatike (kategoria 21 = Amortizimi), nga 1, rifillojne cdo vit si formatet e skriptit 14
DECLARE @formate TABLE (kodi VARCHAR(30), emri VARCHAR(200), kontrolli INT);
INSERT INTO @formate VALUES
 ('Amortizim',  'Numer automatik per amortizimet',                       2818),
 ('Rivleresim', 'Numer automatik per amortizimin fillestar dhe rivleresimet', 2839);

DECLARE @kodi VARCHAR(30), @emri VARCHAR(200), @ktr INT, @id INT;
DECLARE c CURSOR LOCAL FAST_FORWARD FOR SELECT kodi, emri, kontrolli FROM @formate;
OPEN c;
FETCH NEXT FROM c INTO @kodi, @emri, @ktr;
WHILE @@FETCH_STATUS = 0
BEGIN
    SELECT @id = IDNRAUTOM FROM T_NRAUTOM WHERE IDNDERMARJE = @nd AND KODINRAUTOM = @kodi;
    IF @id IS NULL
    BEGIN
        INSERT INTO T_NRAUTOM (KODINRAUTOM, EMERTIMINRAUTOM, FILLONNRAUTOM, MBARONNRAUTOM, HAPINRAUTOM, DREJTIMINRAUTOM,
                               NGADATA, DERIME, MAJTASNRAUTOM, DJATHTASNRAUTOM, PERIUDHANRAUTOM, GJATESIANRAUTOM,
                               IDNDERMARJE, VITI, IDPERDORUESI, IDSTATUSDOK, DTKRIJIMI, KATEGORIA, LAJMEROPARANRFUNDIT, INTERVALI)
        VALUES (@kodi, @emri, 1, 0, 1, 0, '2013-01-01', '9999-12-31 23:59:59.997', '', '', 3, 0,
                @nd, 0, @perdoruesi, 1, GETDATE(), 21, 0, 0);
        SET @id = SCOPE_IDENTITY();
    END

    UPDATE a SET a.IDNRAUTOMATIK = @id
    FROM T_ATRIBUTETRUPI a
    JOIN T_KONFIGAMBJENTE k ON k.IDKONFIGAMBJENTE = a.IDKONFIGAMBJENTE
    WHERE k.IDNDERMARJE = @nd AND a.IDKONTROLL = @ktr AND a.IDNRAUTOMATIK IS NULL;

    PRINT @kodi + ': format ' + CAST(@id AS VARCHAR) + ', konfigurime te lidhura ' + CAST(@@ROWCOUNT AS VARCHAR);
    SET @id = NULL;
    FETCH NEXT FROM c INTO @kodi, @emri, @ktr;
END
CLOSE c; DEALLOCATE c;

COMMIT;
