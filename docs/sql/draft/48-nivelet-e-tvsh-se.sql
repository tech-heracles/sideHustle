/*
  DRAFT 48 (2026-12-27): nivelet e TVSH-se te Shqiperise ne faqen Taksat (Shto_NivelTvsh.aspx, T_TAKSAT), qe cdo ndermarrje e re t'i kete.
  Burimet:
    - normat: ligji 92/2014, nenet 48-49, i ndryshuar me ligjin 126/2026. 21% standarde dhe 10% akomodimi nga 1 janari 2027, 6% ushqimet baze
      https://tatime.gov.al/njoftim-mbi-ndryshimet-e-normave-te-tvsh-se-nga-1-janari-2027/
      https://tatime.gov.al/zbatimi-i-normave-te-reja-te-tvsh-se-nga-1-janari-2027-sqarime-dhe-raste-praktike/
    - perjashtimet: nenet 51, 53 dhe 54; shkalla zero: nenet 59-62 dhe 64
    - kodet e fiskalizimit: Fiscalisation-Service-Functional v06 (EX): TYPE_1 = neni 51, TYPE_2 = nenet 53 e 54, TAX_FREE = te tjera pa TVSH
      MARGIN_SCHEME nuk shtohet: easyPOS nuk e mbeshtet (KerkesaFiskale.KodiTvsh). Eksporti i mallrave nuk ka nivel: del nga lloji i fatures.
  Cfare ben:
    1. modelet M_DEFAULT (-1) dhe M_BUXHETOR (-2): nivelet qe mungojne, si kopje e "Nivel 20" (llogarite 4456/4457). Mo-KS (Kosova) nuk preket.
    2. vetem ne DRAFT*: te njejtat nivele edhe per ndermarrjet e tij (AVEC).
    3. prc_T_NDERMARJE_shtoVleratDefaultNdermarrjes: ndermarrja e re merr edhe tipin e perjashtimit (deri tani humbiste ne kopjim), ne rradhen
       e modelit; dhe nga 1 janari 2027 ndermarrja e re nga M_DEFAULT ka "Nivel 21" si nivel te vetin, jo "Nivel 20".
  Asnje nivel ekzistues nuk ndryshohet: "Nivel 20" mbetet 20%, sepse e perdorin faturat e vjetra. Niveli qe ekziston (edhe i fshire, edhe me
  kod tjeter por me te njejten norme) nuk shtohet perseri. Ekzekutimi i dyte nuk ndryshon asgje.
    - kthimi mbrapsht: 48-rollback-nivelet-e-tvsh-se.sql
  Run: avec-db-upgrade.ps1 (manifest draft-48) ose sqlcmd -S localhost\HERACLES -d DRAFT -E -C -b -I -f 65001 -i 48-nivelet-e-tvsh-se.sql
*/
SET XACT_ABORT ON;
SET NOCOUNT ON;
SET QUOTED_IDENTIFIER ON;
SET ANSI_NULLS ON;

IF SCHEMA_ID('hequr') IS NULL EXEC('CREATE SCHEMA hequr');

BEGIN TRAN;

IF OBJECT_ID('hequr.T_TAKSAT_48') IS NULL
    CREATE TABLE hequr.T_TAKSAT_48 (IDTAKSA numeric(18,0) PRIMARY KEY, IDNDERM numeric(18,0) NOT NULL, KODI varchar(20) NOT NULL);
IF OBJECT_ID('hequr.T_PROCEDURA_48') IS NULL
    CREATE TABLE hequr.T_PROCEDURA_48 (EMRI sysname PRIMARY KEY, TEKSTI nvarchar(max) NOT NULL);

DECLARE @n TABLE (nr int PRIMARY KEY, KODI varchar(20), PERSHKRIMI varchar(100), NORMA decimal(18,10), PERJASHTUAR bit, ZERO bit, TIPI varchar(20));
INSERT @n VALUES
 (1, 'Nivel 0',              'Nivel tvsh 0%',                                                             0, 0, 0, NULL),
 (2, 'Nivel 6',              'Nivel tvsh 6%',                                                             6, 0, 0, NULL),
 (3, 'Nivel 10',             'Nivel tvsh 10%',                                                           10, 0, 0, NULL),
 (4, 'Nivel 21',             'Nivel tvsh 21%',                                                           21, 0, 0, NULL),
 (5, 'Perjasht. neni 51',    'Perjashtuar, neni 51: shendetesi, barna, arsim dhe interes i pergjithshem', 0, 1, 0, 'TYPE_1'),
 (6, 'Perjasht. neni 53-54', 'Perjashtuar, nenet 53-54: sigurime, financa, toka, ndertesa, qira',         0, 1, 0, 'TYPE_2'),
 (7, 'Shkalle zero',         'Shkalle zero, nenet 59-62 e 64: transport nderk., diplomate (jo eksport)',  0, 1, 1, 'TAX_FREE');

INSERT dbo.T_TAKSAT (KODI, PERSHKRIMI, NORMAPERQINDJE, IDNDERM, LLOGARID, LLOGARIK, IDLLOJTAKSE, NJESI, IDPERDORUESI, IDKONFIG,
                     IDSTATUSDOK, DTKRIJIMI, AKTIV, LLOGARIDOG, EPERJASHTUAR, APLIKOTVSHNEFLETEDOGANORE, FURNIZIMEZERO, ShitjePaTvshTaksa, TIPIIPERJASHTIMIT)
OUTPUT inserted.IDTAKSA, inserted.IDNDERM, inserted.KODI INTO hequr.T_TAKSAT_48 (IDTAKSA, IDNDERM, KODI)
SELECT v.KODI, v.PERSHKRIMI, v.NORMA, b.IDNDERM, b.LLOGARID, b.LLOGARIK, 1, b.NJESI, b.IDPERDORUESI, b.IDKONFIG,
       1, GETDATE(), 1, b.LLOGARIDOG, v.PERJASHTUAR, b.APLIKOTVSHNEFLETEDOGANORE, v.ZERO, 0, v.TIPI
FROM dbo.T_NDERMARJE nd
CROSS APPLY (SELECT TOP (1) t.* FROM dbo.T_TAKSAT t WHERE t.IDNDERM = nd.IDNDERMARJE AND t.KODI = 'Nivel 20' AND t.IDLLOJTAKSE = 1
             AND t.IDSTATUSDOK <> 2 ORDER BY t.IDTAKSA) b
CROSS JOIN @n v
WHERE nd.IDSTATUSDOK <> 2 AND (nd.IDNDERMARJE IN (-1, -2) OR (nd.IDNDERMARJE > 0 AND DB_NAME() LIKE 'DRAFT%'))
  AND NOT EXISTS (SELECT 1 FROM dbo.T_TAKSAT x WHERE x.IDNDERM = nd.IDNDERMARJE
                  AND (x.KODI = v.KODI
                       OR (x.IDLLOJTAKSE = 1 AND x.NORMAPERQINDJE = v.NORMA AND ISNULL(x.TIPIIPERJASHTIMIT, '') = ISNULL(v.TIPI, ''))))
ORDER BY nd.IDNDERMARJE DESC, v.nr;

-- procedura ndryshohet ne vend: vetem kater copat me poshte, pjesa tjeter mbetet ajo qe ka databaza
DECLARE @emri sysname = 'prc_T_NDERMARJE_shtoVleratDefaultNdermarrjes';
DECLARE @t nvarchar(max) = OBJECT_DEFINITION(OBJECT_ID('dbo.' + @emri));
IF @t IS NULL THROW 50048, 'Procedura prc_T_NDERMARJE_shtoVleratDefaultNdermarrjes nuk u gjet.', 1;
IF CHARINDEX('TIPIIPERJASHTIMIT', @t) = 0
BEGIN
    DECLARE @c TABLE (nr int PRIMARY KEY, vjeter nvarchar(400) COLLATE Latin1_General_BIN2, ri nvarchar(1000) COLLATE Latin1_General_BIN2);
    INSERT @c VALUES
     (1, N'aktiv,LLOGARIDOG)', N'aktiv,LLOGARIDOG, EPERJASHTUAR, APLIKOTVSHNEFLETEDOGANORE, FURNIZIMEZERO, ShitjePaTvshTaksa, TIPIIPERJASHTIMIT)'),
     (2, N'aktiv,llogaridog', N'aktiv,llogaridog, EPERJASHTUAR, APLIKOTVSHNEFLETEDOGANORE, FURNIZIMEZERO, ShitjePaTvshTaksa, TIPIIPERJASHTIMIT'),
     (3, N'FROM T_TAKSAt WHERE IDNDERM = ''+convert(varchar(20),@IDNDERMNGA) + ''  AND IDSTATUSDOK<>2 ''',
         N'FROM T_TAKSAt WHERE IDNDERM = ''+convert(varchar(20),@IDNDERMNGA) + ''  AND IDSTATUSDOK<>2 ORDER BY IDTAKSA'''),
     (4, N' AND kodi= (SELECT kodi FROM t_taksat WHERE IDNDERM=',
         N' AND IDSTATUSDOK<>2 AND kodi= (SELECT CASE WHEN GETDATE()>=''''20270101'''' AND IDNDERM=-1 AND KODI=''''Nivel 20'''' AND EXISTS (SELECT 1 FROM T_TAKSAT t21 WHERE t21.IDNDERM=-1 AND t21.KODI=''''Nivel 21'''' AND t21.IDSTATUSDOK<>2) THEN ''''Nivel 21'''' ELSE KODI END FROM t_taksat WHERE IDNDERM=');
    DECLARE @i int = 1, @v nvarchar(400), @r nvarchar(1000), @b nvarchar(max) = @t, @p int;
    WHILE @i <= 4
    BEGIN
        SELECT @v = vjeter, @r = ri FROM @c WHERE nr = @i;
        SET @p = CHARINDEX(@v COLLATE Latin1_General_BIN2, @b COLLATE Latin1_General_BIN2);
        IF @p = 0 OR CHARINDEX(@v COLLATE Latin1_General_BIN2, @b COLLATE Latin1_General_BIN2, @p + 1) > 0
            THROW 50048, 'prc_T_NDERMARJE_shtoVleratDefaultNdermarrjes ka tekst te papritur: nuk u ndryshua asgje.', 1;
        SET @b = STUFF(@b, @p, LEN(@v), @r);
        SET @i += 1;
    END
    SET @p = CHARINDEX('CREATE', @b);
    SET @b = STUFF(@b, @p, 6, 'ALTER');
    IF NOT EXISTS (SELECT 1 FROM hequr.T_PROCEDURA_48) INSERT hequr.T_PROCEDURA_48 VALUES (@emri, @t);
    EXEC (@b);
END

COMMIT;

SELECT IDNDERM, KODI, IDTAKSA FROM hequr.T_TAKSAT_48 ORDER BY IDNDERM DESC, IDTAKSA;
