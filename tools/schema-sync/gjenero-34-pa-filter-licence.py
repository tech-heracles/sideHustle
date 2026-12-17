"""Gjeneron docs/sql/draft/34-pa-filter-licence.sql + rollback nga tekstet e DRAFT (kontrollon qe AVEC ka te njejtin tekst)."""
import re, sys, pyodbc

import os
# fjalekalimi i login-it AVEC merret nga mjedisi: $env:DRAFT_PWD = '...'
DRAFT = 'DRIVER={ODBC Driver 17 for SQL Server};SERVER=localhost\\HERACLES;DATABASE=DRAFT;UID=AVEC;PWD=' + os.environ.get('DRAFT_PWD', '')
AVEC = 'DRIVER={ODBC Driver 17 for SQL Server};SERVER=localhost\\SQL2017;DATABASE=AVEC;Trusted_Connection=yes'
OUT = sys.argv[1]

I = re.I
S = re.I | re.S
TOP1 = r'\(\s*SELECT\s+TOP\s*\(\s*1\s*\)\s*tr\.IDLICENCA\s+FROM\s+T_ROLI\s+tr\s+INNER\s+JOIN\s+T_ROLPERDORUES\s+AS\s+RP\s+ON\s+rp\.IDROLI\s*=\s*tr\.IDROLI\s+WHERE\s+rp\.IDPERDORUES\s*=\s*@IDPERDORUESI\s*\)'

LJ = r'INNER\s+JOIN\s+(?:dbo\.)?T_LICENCA(\s+ON\s+nderm\.IDLICENCA\s*=)'
LJR = r'LEFT JOIN T_LICENCA\1'
FK = r'idlicenca\s*=\s*\(\s*select\s+idlicenca\s+from\s+t_ndermarje\s+where\s+idndermarje\s*=\s*@idndermarrje\s*\)'
PW1 = 'IDKONFIGURIMEPASSWORD = (SELECT MIN(IDKONFIGURIMEPASSWORD) FROM T_KONFIGURIMEFJALEKALIMI)'

# (procedura, [(regex, zevendesim, sa here; -1 = te pakten nje)])
NDRYSHIMET = [
    # Rolet: rolet e te gjitha ndermarrjeve; roli -1 (super) mbetet i dukshem vetem per perdoruesit me rol -1
    ('prc_T_ROLI_merrRoletDT', [(r'\(\s*r\.IDLICENCA\s*=\s*@IDLICENCA\s+AND\s+IDROLI\s*>\s*0\s*\)', '(IDROLI > 0)', 1)]),
    ('prc_T_ROLI_merrRoletDTSipasLidhjes', [(r'\(\s*r\.IDLICENCA\s*=\s*@IDLICENCA\s+AND\s+IDROLI\s*>\s*0\s*\)', '(IDROLI > 0)', 2)]),
    ('prc_T_ROLI_ktheIdMeKod', [(r'\(\s*R\.IDLICENCA\s*=\s*@IDLICENCA\s+AND\s+IDROLI\s*>\s*0\s*\)', '(IDROLI > 0)', 1)]),
    ('prc_T_ROLI_merrRoletDTJoSuper', [(r'IDLICENCA\s*=\s*@IDLICENCA\s+AND\s+', '', 1)]),
    ('prc_T_ROLI_selectLike', [(r'IDLICENCA\s*=\s*@IDLICENCA\s+AND\s+', '', 1)]),
    ('prc_T_ROLI_ktheIdMeKodDheLicence', [(r'\s+AND\s+IDLICENCA\s*=\s*@IDLICENCA', '', 1)]),
    # Perdoruesit: te gjithe perdoruesit me rol, pavaresisht licences se rolit
    ('prc_T_PERDORUESI_merrPerdoruesitSipasLicencesDT', [(r'R\.IDLICENCA\s*=\s*@IDLICENCA', '1 = 1', 1)]),
    ('prc_T_PERDORUESI_merrPerdoruesitSipasLicencesDTJoSuper', [(r'T_ROLI\.IDLICENCA\s*=\s*@IDLICENCA', '1 = 1', 1)]),
    ('prc_T_PERDORUESI_merrSipasLicencesDT_Eksport', [(r'R\.IDLICENCA\s*=\s*@IDLICENCA', '1 = 1', 1)]),
    ('prc_T_PERDORUESI_merrNumerPerdoruesishSipasLicences', [(r'R\.IDLICENCA\s*=\s*@IDLICENCA', '1 = 1', 1)]),
    ('prc_T_PERDORUESI_merrGjithePerdoruesitLidhurMeAgjent', [(r'R\.IDLICENCA\s*=\s*@IDLICENCA', '1 = 1', 1)]),
    ('prc_T_PERDORUESI_merrGjithePerdoruesitLike', [(r'(JOIN\s+T_ROLI\s+R\s+ON\s+R\.IDROLI\s*=\s*T_ROLPERDORUES\.IDROLI)\s+AND\s+IDLICENCA\s*=\s*@IDLICENCA', r'\1', 1)]),
    ('prc_T_PERDORUESI_merrGjithePerdoruesitE_Licences', [(r'R\.IDLICENCA\s*=\s*' + TOP1, '1 = 1', 1)]),
    ('prc_T_PERDORUESI_merrGjithePerdoruesitE_LicencesSipasAutorizimit', [(r'R\.IDLICENCA\s*=\s*' + TOP1, '1 = 1', 2)]),
    ('prc_T_USERTRACK_sel_perGRID', [(r'r\.IDLICENCA\s*=\s*@IDLICENCA', '1 = 1', 1)]),
    ('prc_T_PERDORUES_ktheEmailSipasKodRolit', [(r'\s+AND\s+IDLICENCA\s*=\s*@idLicenca', '', 1)]),
    ('prc_T_PERDORUES_ktheKodetRoleveTePerdoruesit', [(r'\s+AND\s+IDLICENCA\s*=\s*@idLicenca', '', 1)]),
    # Ndermarrjet: te gjitha ndermarrjet e databazes
    ('prc_T_NDERMARJE_ktheNdermarjetDT', [(r'OR\s+nderm\.IDLICENCA\s*=\s*@IDLICENCA', 'OR 1 = 1', 1)]),
    ('prc_T_NDERMARJE_ktheNdermarjetDheViteDT', [(r'OR\s+NDERM\.IDLICENCA\s*=\s*@IDLICENCA', 'OR 1 = 1', 1)]),
    ('prc_T_NDERMARJE_merrGjitheNdermarrjet', [(r'OR\s+nderm\.IDLICENCA\s*=\s*@IDLICENCA', 'OR 1 = 1', 1)]),
    ('prc_T_NDERMARJE_ktheNdermarrjeMeme', [(r'\s+AND\s+nderm\.IDLICENCA\s*=\s*@IdLicenca', '', 1)]),
    ('prc_T_NDERMARJE_ktheIdNdermarrjenEPareNeListeTeKonfigurimeEmail',
     [(r'inner\s+join\s+\(SELECT\s+IDLICENCA\s+FROM.*?ON\s+Licenca\.IDLICENCA\s*=\s*tn\.IDLICENCA', '', 1)]),
    ('prc_T_ROLDREJTAKOKA_merrNdermarrjetIdRoli',
     [(r'INNER\s+JOIN\s+T_LICENCA\s+on\s+T_NDERMARJE\.IDLICENCA\s*=\s*T_LICENCA\.IDLICENCA\s+'
       r'INNER\s+JOIN\s+T_ROLI\s+ON\s+T_ROLI\.IDLICENCA\s*=\s*T_LICENCA\.IDLICENCA\s+'
       r'INNER\s+JOIN\s+T_ROLPERDORUES\s+ON\s+T_ROLPERDORUES\.IDROLI\s*=\s*T_ROLI\.IDROLI\s+AND\s+T_ROLPERDORUES\.IDPERDORUES\s*=\s*@IDPERDORUESI\s+', '', 1)]),
    # Grupet e ndermarrjeve
    ('prc_T_GRUPENDERMARRJE_merrGrupSipasLicences', [(r'IDLICENCA\s*=\s*@IDLICENCA\s+AND\s+', '', 1)]),
    ('prc_T_GRUPENDERMARRJE_ekzistonGrup', [(r'\s+AND\s+IDLICENCA\s*=\s*@IDLICENCA', '', 1)]),
    ('prc_T_GRUPENDERMARRJE_merrGrupArkeBankeSipasKodit', [(r'\s+AND\s+IDLICENCA\s*=\s*@IDLICENCA', '', 1)]),
    # Ndermarrjet: T_LICENCA vetem per kolonat informative (LEFT JOIN), s'heq me ndermarrje
    ('prc_T_NDERMARJE_ktheNdermarjeDR', [(LJ, LJR, 1)]),
    ('prc_T_NDERMARJE_ktheNdermarjeDheViteDR', [(LJ, LJR, 1)]),
    ('prc_T_NDERMARJE_ktheNdermarrje', [(LJ, LJR, 1)]),
    ('prc_T_NDERMARJE_ktheNdermarrjeBijSipasMemes', [(LJ, LJR, 1)]),
    ('prc_T_NDERMARJE_ktheNdermarrjeBijSipasMemesDheOwn', [(LJ, LJR, 2)]),
    ('prc_T_NDERMARJE_ktheNdermarrjeBijSipasRaportueses', [(LJ, LJR, 1)]),
    ('prc_T_NDERMARJE_ktheNdermarrjeRaportueseSipasNivelit', [(LJ, LJR, 1)]),
    ('prc_T_NDERMARJE_ktheNdermarrjeSipasKodit', [(LJ, LJR, 1)]),
    # Perdoruesi i ndermarrjes meme: pa lidhje me licencen
    ('prc_T_PERDORUESI_MERR_PERDORUES_MEUSERNAME',
     [(r'FROM\s+T_PERDORUESI\s+INNER\s+JOIN.*?T_PERDORUESI\.IDSTATUSDOK\s*<>\s*2',
       'FROM T_PERDORUESI\n\tWHERE PERDORUESUSERNAME = @PERDORUESUSERNAME AND T_PERDORUESI.IDSTATUSDOK <> 2\n'
       '\t\tAND EXISTS (SELECT 1 FROM T_ROLPERDORUES rp INNER JOIN T_ROLI r ON r.IDROLI = rp.IDROLI\n'
       '\t\t            WHERE rp.IDPERDORUES = T_PERDORUESI.IDPERDORUES AND r.IDSTATUSDOK <> 2)\n'
       '\t\tAND EXISTS (SELECT 1 FROM T_NDERMARJE n WHERE n.PRIND = 1 AND n.IDSTATUSDOK <> 2)', 1)]),
    # Filtrat e gridave: te perbashket per te gjitha ndermarrjet e databazes
    ('prc_T_FILTERKOKA_PER_MODUL_sel', [(FK, '1 = 1', 1)]),
    ('prc_T_FILTERKOKA_SIPAS_MODULIT_sel', [(FK, '1 = 1', 1)]),
    # Historiku i veprimeve: perdoruesit e te gjitha roleve
    ('PRC_RAP_MENAXHERIALE_HISTORIKU_VEPRIMEVE',
     [(r"R\.IDLICENCA\s*=\s*\(\s*SELECT\s+IDLICENCA\s+FROM\s+T_NDERMARJE\s+WHERE\s+T_NDERMARJE\.IDNDERMARJE\s*=\s*'\s*\+\s*@IdNdermarje\s*\+\s*'\s*\)", '1 = 1', -1)]),
    ('PRC_RAP_MENAXHERIALE_HISTORIKU_VEPRIMEVE_BUXHETI', [(r'WHERE\s+IDLICENCA\s*=\s*@IDLICENCA\)', 'WHERE 1 = 1)', 3)]),
    # Konfigurimi i fjalekalimeve: nje konfigurim per databaze (rreshti i pare), jo per licence
    ('prc_T_KONFIGURIMEFJALEKALIMI_selSipasPerdoruesit', [(r'WHERE\s+tkf\.IDLICENCA\s*=\s*@IDLICENCA', 'WHERE tkf.' + PW1, 1)]),
    ('prc_T_KonfigurimeFjalekalimi_selSipasPunonjesit', [(r'WHERE\s+tkf\.IDLICENCA\s*=\s*@IDLICENCA', 'WHERE tkf.' + PW1, 1)]),
    ('prc_T_KONFIGURIMEFJALEKALIMI_selSipasPerdoruesLicence',
     [(r'\[IDLICENCA\]\s*=\s*@IDLICENCA', '1 = 1', 1), (r'WHERE\s+tkf\.IDLICENCA\s*=\s*@IDLICENCA', 'WHERE tkf.' + PW1, 1)]),
    ('prc_T_KONFIGURIMEFJALEKALIMI_kaKonfigSipasLicences',
     [(r'WHERE\s+T_KonfigurimeFjalekalimi\.IDLICENCA\s*=\s*@IDLICENCA', 'WHERE T_KonfigurimeFjalekalimi.' + PW1, 1)]),
    ('prc_T_KONFIGURIMEFJALEKALIMI_upd', [(r'WHERE\s+IDLICENCA\s*=\s*@IDLICENCA', 'WHERE 1 = 1', 1)]),
]


def lexo(cs):
    c = pyodbc.connect(cs)
    r = {}
    for emri, d, qi, an in c.execute(
            "SELECT o.name, m.definition, m.uses_quoted_identifier, m.uses_ansi_nulls FROM sys.sql_modules m "
            "JOIN sys.objects o ON o.object_id = m.object_id WHERE SCHEMA_NAME(o.schema_id) = 'dbo'"):
        r[emri] = (d.replace('\r\n', '\n').replace('\r', '\n'), qi, an)
    return r


def create_or_alter(d):
    d2, n = re.subn(r'\bCREATE\s+(OR\s+ALTER\s+)?PROC(EDURE)?\b', 'CREATE OR ALTER PROCEDURE', d, count=1, flags=I)
    assert n == 1
    return d2


def batch(emri, d, qi, an):
    return (f"-- {emri}\nSET QUOTED_IDENTIFIER {'ON' if qi else 'OFF'};\nGO\nSET ANSI_NULLS {'ON' if an else 'OFF'};\nGO\n"
            + create_or_alter(d).strip() + "\nGO\n\n")


SHENJA = '34-pa-filter-licence: licenca'
# tekstet origjinale per procedurat qe jane ndryshuar tashme nga 34 (rollback-u i pare)
origj = {}
try:
    rb = open(OUT + '\\34-rollback-pa-filter-licence.sql', encoding='utf-8').read().replace('\r\n', '\n')
    for m in re.finditer(r'^-- (\S+)\nSET QUOTED_IDENTIFIER \w+;\nGO\nSET ANSI_NULLS \w+;\nGO\n(.*?)\nGO\n', rb, flags=re.M | re.S):
        origj[m.group(1)] = m.group(2)
except FileNotFoundError:
    pass

draft, avec = lexo(DRAFT), lexo(AVEC)
norm = lambda s: re.sub(r'\s+', ' ', s).strip().lower()
para, pas, perdinamik = [], [], []
for emri, ndr in NDRYSHIMET:
    d, qi, an = draft[emri]
    if SHENJA in d:
        d = origj[emri]
    a = avec[emri][0]
    if SHENJA not in a and norm(create_or_alter(a)) != norm(create_or_alter(d)):
        print(f'KUJDES: {emri} ndryshon AVEC vs DRAFT')
    i_ri = d
    for rx, zv, sa in ndr:
        i_ri, n = re.subn(rx, zv, i_ri, flags=S)
        if (sa == -1 and n < 1) or (sa != -1 and n != sa):
            sys.exit(f'{emri}: {rx!r} u gjet {n} here, pritej {sa}')
        if sa == -1:
            print(f'  {emri}: {n} zevendesime')
    i_ri = i_ri.rstrip() + '\n-- ' + SHENJA + ' vendoset vetem ne Firebase, IDLICENCA nuk filtron me\n'
    para.append(batch(emri, d, qi, an))
    pas.append(batch(emri, i_ri, qi, an))
    perdinamik.append((emri, create_or_alter(i_ri).strip(), qi, an))
    print('ok', emri)

koka = """-- {titulli}
-- Gjeneruar nga tekstet e DRAFT (2026-12-17). Nje databaze = nje klient; licenca vendoset vetem ne Firebase
-- (accountingLicences). T_LICENCA / IDLICENCA nuk ndajne e as fshehin me role, perdorues, ndermarrje, grupe,
-- filtra, historik apo konfigurimin e fjalekalimeve.
-- {pershkrim}
-- Ekzekutohet disa here pa problem (CREATE OR ALTER). SQL Server 2016 SP1+.
SET NOCOUNT ON;
GO

"""
open(OUT + '\\34-pa-filter-licence.sql', 'w', encoding='utf-8', newline='\r\n').write(
    koka.format(titulli='34-pa-filter-licence.sql', pershkrim=f'{len(pas)} procedura: hiqet vetem kushti IDLICENCA; rolet super (IDROLI <= 0) mbeten te fshehura per jo-super.') + ''.join(pas))
open(OUT + '\\34-rollback-pa-filter-licence.sql', 'w', encoding='utf-8', newline='\r\n').write(
    koka.format(titulli='34-rollback-pa-filter-licence.sql', pershkrim='Rikthen tekstet origjinale te procedurave te 34.') + ''.join(para))
print(len(pas), 'procedura')

# 07-final per SSMS: gjithcka ne nje batch, ne nje transaksion; procedurat me sp_executesql
def exec_proc(e, d, qi, an):
    q = d.replace("'", "''")
    if qi and an:
        return f"    PRINT N'  {e}';\n    EXEC sys.sp_executesql N'" + q + "';\n\n"
    # ruan QUOTED_IDENTIFIER / ANSI_NULLS origjinale: batch i brendshem pas SET-eve
    s = f"SET QUOTED_IDENTIFIER {'ON' if qi else 'OFF'}; SET ANSI_NULLS {'ON' if an else 'OFF'}; EXEC sys.sp_executesql N''" + q.replace("'", "''") + "'';"
    return f"    PRINT N'  {e}';\n    EXEC sys.sp_executesql N'" + s + "';\n\n"


def trup(skedar):
    t = open(OUT + '\\' + skedar, encoding='utf-8').read().replace('\r\n', '\n')
    t = re.sub(r'^(SET NOCOUNT ON;|SET XACT_ABORT ON;|BEGIN TRAN;|COMMIT;)\s*$', '', t, flags=re.M)
    return t.strip()


t35 = trup('35-roli-super-te-drejta-te-plota.sql')
t35, kontrolli = t35.split('-- Kontroll:', 1)
t36 = trup('36-heqja-role-jetime.sql')
procs = ''.join(exec_proc(*x) for x in perdinamik)
final = f"""-- 07-final-oltjan.sql (2026-12-17) - Oltjan Hasalla, databaza AVEC (SQL Server 2017)
-- Hapeni ne SSMS dhe shtypni Execute (F5). Para ekzekutimit merrni nje backup te AVEC.
-- Permban: draft 34 (procedurat pa filter IDLICENCA, {len(perdinamik)} procedura), draft 35 (roli -1 / konfig me te drejta
-- te plota, pa "FST vetem me konvertim") dhe draft 36 (fshirja e roleve te vjetra pa perdorues e pa te drejta).
-- Gjithcka ne nje transaksion: nese dicka deshton, asgje nuk ndryshon. Mund te ekzekutohet disa here.
USE [AVEC];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
SET ANSI_PADDING ON;
SET ANSI_WARNINGS ON;
SET ARITHABORT ON;
SET CONCAT_NULL_YIELDS_NULL ON;
SET NUMERIC_ROUNDABORT OFF;
SET XACT_ABORT ON;
SET NOCOUNT ON;
GO
BEGIN TRY
    BEGIN TRAN;

    PRINT N'1/3 Procedurat pa filter licence:';
{procs}
    PRINT N'2/3 Roli -1 (konfig) me te drejta te plota:';
{t35.strip()}

    PRINT N'3/3 Rolet e vjetra pa perdorues dhe pa te drejta:';
{t36}

    COMMIT;
    PRINT N'U KRYE ME SUKSES.';
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0 ROLLBACK;
    PRINT N'GABIM - asgje nuk u ndryshua: ' + ERROR_MESSAGE();
    THROW;
END CATCH;
GO

-- Kontroll: {kontrolli.strip()}

SELECT KonfigFST = CONCAT('D_KONVERTIMI max per rolin -1: ', MAX(CAST(D_KONVERTIMI AS int)), ', role te dukshme: ',
       (SELECT COUNT(*) FROM T_ROLI WHERE IDROLI > 0 AND MODEL <> 0 AND IDSTATUSDOK <> 2))
FROM   T_ROLDREJTAKOKA WHERE IDROLI = -1;
GO
"""
open(sys.argv[2], 'w', encoding='utf-8-sig', newline='\r\n').write(final)
print('07 ok')