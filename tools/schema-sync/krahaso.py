"""
Krahason skemen e nje databaze burim (DRAFT) me nje databaze objektiv (p.sh. kopja e nje klienti) ne te njejtin
server dhe shkruan:
  - <dalja>-raport.txt : cfare ndryshon (objekte, tabela, kolona, indekse, FK, tipe tabelash)
  - <dalja>.sql        : skripti qe e sjell skemen e objektivit si ate te burimit, pa humbur te dhena

Rregullat e skriptit (te dhenat e klientit nuk fshihen kurre):
  - procedura/funksione/view/trigger qe mungojne ose ndryshojne -> DROP + CREATE me tekstin e burimit;
  - procedura/funksione/view/trigger vetem ne objektiv -> kalojne ne skemen [hequr] (rikthehen me ALTER SCHEMA dbo TRANSFER),
    pervec atyre qe i permend nje tabele konfigurimi e objektivit (raporte te klientit: T_RAPORTI, T_SP ...) -> mbeten, ne raport;
  - tabela qe mungojne -> CREATE TABLE (kolona, default, PK); tabela vetem ne objektiv -> mbeten (raport);
  - kolona qe mungojne -> ADD; tipi ndryshe -> ALTER COLUMN; kolona vetem ne objektiv -> mbeten (raport);
  - indekse / FK / check qe mungojne -> CREATE; indekse vetem ne objektiv -> mbeten (raport).
Skema [hequr] perjashtohet nga krahasimi ne te dyja anet.

Perdorimi:
  python krahaso.py --server "localhost\\HERACLES" --burim DRAFT --objektiv web_vg1 --dalja ..\\..\\docs\\sql\\klientet\\web_vg1\\01-skema-si-draft
  Login: AVEC_SQL_USER / AVEC_SQL_PASSWORD nga mjedisi, perndryshe Windows authentication.
  Skriptin e ekzekutoni me: sqlcmd -S <server> -d <objektiv> -C -f 65001 -i <dalja>.sql -o <log>   (pa -b: vazhdon pas gabimeve)
  Pastaj rinisni krahaso.py: raporti duhet te dale bosh (ose vetem me ato qe mbeten me qellim).
"""
import argparse, os, re, sys, collections
import pyodbc

SKEMA_PERJASHTUAR = {'hequr', 'sys', 'INFORMATION_SCHEMA', 'cdc'}
# tabela konfigurimi ku nje klient mund te kete raporte/procedura te veta: nje modul i permendur ketu nuk levizet
TABELA_REFERENCE = ['T_RAPORTI', 'T_SP', 'T_RAPORTIPARAMETRA', 'T_KOMPONENTE', 'T_MENU']


def lidhu(server, db):
    u, p = os.environ.get('AVEC_SQL_USER'), os.environ.get('AVEC_SQL_PASSWORD')
    auth = f'UID={u};PWD={p}' if u else 'Trusted_Connection=yes'
    return pyodbc.connect(f'DRIVER={{ODBC Driver 18 for SQL Server}};SERVER={server};DATABASE={db};{auth};'
                          'TrustServerCertificate=yes', autocommit=True)


def q(cn, sql):
    cur = cn.cursor()
    cur.execute(sql)
    cols = [c[0] for c in cur.description]
    return [dict(zip(cols, r)) for r in cur.fetchall()]


def qn(n):
    return '[' + n.replace(']', ']]') + ']'


def lit(s):
    return "N'" + s.replace("'", "''") + "'"


class Skema:
    def __init__(self, cn):
        ex = ','.join(lit(s) for s in SKEMA_PERJASHTUAR)
        self.skemat = {r['name'] for r in q(cn, f"SELECT name FROM sys.schemas WHERE name NOT IN ({ex}) AND schema_id < 16384")}
        self.module = {}
        for r in q(cn, f"""
            SELECT s.name sk, o.name em, RTRIM(o.type) tip, m.definition def, m.uses_ansi_nulls an, m.uses_quoted_identifier qi,
                   OBJECT_SCHEMA_NAME(o.parent_object_id) psk, OBJECT_NAME(o.parent_object_id) pem
            FROM sys.objects o JOIN sys.sql_modules m ON m.object_id = o.object_id JOIN sys.schemas s ON s.schema_id = o.schema_id
            WHERE o.is_ms_shipped = 0 AND o.type IN ('P','V','FN','IF','TF','TR') AND s.name NOT IN ({ex})"""):
            self.module[(r['sk'], r['em'])] = r
        # varesite (per rradhen e krijimit te view/funksioneve)
        self.varesi = collections.defaultdict(set)
        for r in q(cn, f"""
            SELECT OBJECT_SCHEMA_NAME(d.referencing_id) sk, OBJECT_NAME(d.referencing_id) em,
                   COALESCE(d.referenced_schema_name, 'dbo') rsk, d.referenced_entity_name rem
            FROM sys.sql_expression_dependencies d WHERE d.referenced_id IS NOT NULL OR d.referenced_entity_name IS NOT NULL"""):
            if r['em'] and r['rem']:
                self.varesi[(r['sk'], r['em'])].add((r['rsk'], r['rem']))
        self.tabelat = {(r['sk'], r['em']) for r in q(cn, f"""
            SELECT s.name sk, t.name em FROM sys.tables t JOIN sys.schemas s ON s.schema_id = t.schema_id
            WHERE t.is_ms_shipped = 0 AND s.name NOT IN ({ex})""")}
        self.kolonat = collections.OrderedDict()
        for r in q(cn, f"""
            SELECT s.name sk, t.name tb, c.name em, c.column_id id, TYPE_NAME(c.user_type_id) tip, c.max_length ml, c.precision pr, c.scale sc,
                   c.is_nullable nl, c.is_identity idn, CAST(ic.seed_value AS bigint) seed, CAST(ic.increment_value AS bigint) inc,
                   cc.definition komp, cc.is_persisted pers, c.collation_name kol, dc.definition def, dc.name defem,
                   TYPE_NAME(c.system_type_id) sistip, ty.is_user_defined udt
            FROM sys.columns c JOIN sys.tables t ON t.object_id = c.object_id JOIN sys.schemas s ON s.schema_id = t.schema_id
            JOIN sys.types ty ON ty.user_type_id = c.user_type_id
            LEFT JOIN sys.identity_columns ic ON ic.object_id = c.object_id AND ic.column_id = c.column_id
            LEFT JOIN sys.computed_columns cc ON cc.object_id = c.object_id AND cc.column_id = c.column_id
            LEFT JOIN sys.default_constraints dc ON dc.parent_object_id = c.object_id AND dc.parent_column_id = c.column_id
            WHERE t.is_ms_shipped = 0 AND s.name NOT IN ({ex}) ORDER BY s.name, t.name, c.column_id"""):
            self.kolonat.setdefault((r['sk'], r['tb']), collections.OrderedDict())[r['em']] = r
        self.indekset = collections.defaultdict(dict)
        rr = q(cn, f"""
            SELECT s.name sk, t.name tb, i.name em, i.index_id iid, i.type_desc tip, i.is_unique un, i.is_primary_key pk,
                   i.is_unique_constraint uq, i.filter_definition filt, i.ignore_dup_key igd,
                   STUFF((SELECT ',' + QUOTENAME(c.name) + CASE WHEN ic.is_descending_key = 1 THEN ' DESC' ELSE '' END
                          FROM sys.index_columns ic JOIN sys.columns c ON c.object_id = ic.object_id AND c.column_id = ic.column_id
                          WHERE ic.object_id = i.object_id AND ic.index_id = i.index_id AND ic.is_included_column = 0
                          ORDER BY ic.key_ordinal FOR XML PATH(''), TYPE).value('.', 'nvarchar(max)'), 1, 1, '') celes,
                   STUFF((SELECT ',' + QUOTENAME(c.name)
                          FROM sys.index_columns ic JOIN sys.columns c ON c.object_id = ic.object_id AND c.column_id = ic.column_id
                          WHERE ic.object_id = i.object_id AND ic.index_id = i.index_id AND ic.is_included_column = 1
                          ORDER BY c.name FOR XML PATH(''), TYPE).value('.', 'nvarchar(max)'), 1, 1, '') incl
            FROM sys.indexes i JOIN sys.tables t ON t.object_id = i.object_id JOIN sys.schemas s ON s.schema_id = t.schema_id
            WHERE i.type IN (1, 2) AND t.is_ms_shipped = 0 AND i.is_hypothetical = 0 AND s.name NOT IN ({ex})""")
        for r in rr:
            self.indekset[(r['sk'], r['tb'])][self.nenshkrim_ind(r)] = r
        self.fk = collections.defaultdict(dict)
        for r in q(cn, f"""
            SELECT s.name sk, t.name tb, f.name em, OBJECT_SCHEMA_NAME(f.referenced_object_id) rsk, OBJECT_NAME(f.referenced_object_id) rtb,
                   f.delete_referential_action_desc del, f.update_referential_action_desc upd, f.is_disabled dis, f.is_not_trusted nt,
                   STUFF((SELECT ',' + QUOTENAME(COL_NAME(fc.parent_object_id, fc.parent_column_id)) FROM sys.foreign_key_columns fc
                          WHERE fc.constraint_object_id = f.object_id ORDER BY fc.constraint_column_id FOR XML PATH('')), 1, 1, '') kol,
                   STUFF((SELECT ',' + QUOTENAME(COL_NAME(fc.referenced_object_id, fc.referenced_column_id)) FROM sys.foreign_key_columns fc
                          WHERE fc.constraint_object_id = f.object_id ORDER BY fc.constraint_column_id FOR XML PATH('')), 1, 1, '') rkol
            FROM sys.foreign_keys f JOIN sys.tables t ON t.object_id = f.parent_object_id JOIN sys.schemas s ON s.schema_id = t.schema_id
            WHERE s.name NOT IN ({ex})"""):
            self.fk[(r['sk'], r['tb'])][(r['kol'], r['rsk'], r['rtb'], r['rkol'])] = r
        self.check = collections.defaultdict(dict)
        for r in q(cn, f"""
            SELECT s.name sk, t.name tb, c.name em, c.definition def, c.is_disabled dis
            FROM sys.check_constraints c JOIN sys.tables t ON t.object_id = c.parent_object_id JOIN sys.schemas s ON s.schema_id = t.schema_id
            WHERE s.name NOT IN ({ex})"""):
            self.check[(r['sk'], r['tb'])][norm(r['def'])] = r
        self.tipet = {}
        for r in q(cn, f"""
            SELECT s.name sk, tt.name em, tt.type_table_object_id oid FROM sys.table_types tt JOIN sys.schemas s ON s.schema_id = tt.schema_id"""):
            kol = q(cn, f"""SELECT c.name, TYPE_NAME(c.user_type_id) tip, c.max_length ml, c.precision pr, c.scale sc, c.is_nullable nl
                            FROM sys.columns c WHERE c.object_id = {r['oid']} ORDER BY c.column_id""")
            self.tipet[(r['sk'], r['em'])] = kol

    @staticmethod
    def nenshkrim_ind(r):
        return (r['tip'], bool(r['un']), bool(r['pk']), bool(r['uq']), r['celes'] or '', r['incl'] or '', norm(r['filt'] or ''))


def norm(s):
    """Tekst pa hapesira/rreshta te teperta dhe pa kllapa katrore, per krahasim."""
    if s is None:
        return None
    s = re.sub(r'\s+', ' ', s).strip()
    return s


def tip_sql(k):
    t = k['tip']
    if k.get('udt'):
        return qn(t)
    if t in ('varchar', 'char', 'varbinary', 'binary'):
        return f"{t}({'max' if k['ml'] == -1 else k['ml']})"
    if t in ('nvarchar', 'nchar'):
        return f"{t}({'max' if k['ml'] == -1 else k['ml'] // 2})"
    if t in ('decimal', 'numeric'):
        return f"{t}({k['pr']},{k['sc']})"
    if t in ('datetime2', 'time', 'datetimeoffset'):
        return f"{t}({k['sc']})"
    if t == 'float' and k['pr'] != 53:
        return f"float({k['pr']})"
    return t


def kol_sql(k, me_default=True):
    if k['komp']:
        return f"{qn(k['em'])} AS {k['komp']}" + (' PERSISTED' if k['pers'] else '')
    s = f"{qn(k['em'])} {tip_sql(k)}"
    if k['kol'] and k['tip'] in ('varchar', 'char', 'nvarchar', 'nchar', 'text', 'ntext'):
        s += f" COLLATE {k['kol']}"
    if k['idn']:
        s += f" IDENTITY({k['seed']},{k['inc']})"
    s += ' NULL' if k['nl'] else ' NOT NULL'
    if me_default and k['def']:
        s += f" DEFAULT {k['def']}"
    return s


def kol_njejte(a, b):
    ka = (a['tip'], a['ml'], a['pr'], a['sc'], bool(a['nl']), bool(a['idn']), norm(a['komp']))
    kb = (b['tip'], b['ml'], b['pr'], b['sc'], bool(b['nl']), bool(b['idn']), norm(b['komp']))
    return ka == kb


def ind_sql(sk, tb, r):
    filt = f" WHERE {r['filt']}" if r['filt'] else ''
    incl = f" INCLUDE ({r['incl']})" if r['incl'] else ''
    tip = 'CLUSTERED' if r['tip'] == 'CLUSTERED' else 'NONCLUSTERED'
    t = f"{qn(sk)}.{qn(tb)}"
    if r['pk'] or r['uq']:
        lloji = 'PRIMARY KEY' if r['pk'] else 'UNIQUE'
        return f"ALTER TABLE {t} ADD CONSTRAINT {qn(r['em'])} {lloji} {tip} ({r['celes']});"
    un = 'UNIQUE ' if r['un'] else ''
    return (f"IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE object_id = OBJECT_ID({lit(sk + '.' + tb)}) AND name = {lit(r['em'])})\n"
            f"    CREATE {un}{tip} INDEX {qn(r['em'])} ON {t} ({r['celes']}){incl}{filt};")


EMRI_TIPIT = {'P': 'PROCEDURE', 'V': 'VIEW', 'FN': 'FUNCTION', 'IF': 'FUNCTION', 'TF': 'FUNCTION', 'TR': 'TRIGGER'}


def rendit_module(celesat, burim):
    """Funksionet dhe view-t sipas varesive (ato qe perdoren krijohen me pare); pastaj procedurat, pastaj trigerat."""
    prio = {'FN': 0, 'IF': 0, 'TF': 0, 'V': 0, 'P': 1, 'TR': 2}
    grup = sorted(celesat, key=lambda c: (prio[burim.module[c]['tip']], c))
    bashkesi = set(c for c in grup if prio[burim.module[c]['tip']] == 0)
    rradha, vizituar = [], set()

    def vizito(c, rruga):
        if c in vizituar or c in rruga:
            return
        rruga.add(c)
        for d in sorted(burim.varesi.get(c, ())):
            if d in bashkesi:
                vizito(d, rruga)
        rruga.discard(c)
        vizituar.add(c)
        rradha.append(c)

    for c in grup:
        if c in bashkesi:
            vizito(c, set())
    return rradha + [c for c in grup if c not in bashkesi]


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--server', required=True)
    ap.add_argument('--burim', default='DRAFT')
    ap.add_argument('--server-burim', default=None, help='serveri i burimit kur ndryshon nga --server (p.sh. DRAFT ne 2025, klienti ne 2017)')
    ap.add_argument('--objektiv', required=True)
    ap.add_argument('--dalja', required=True)
    a = ap.parse_args()
    if a.objektiv.upper() == a.burim.upper():
        sys.exit('burimi dhe objektivi jane e njejta databaze')

    cb, co = lidhu(a.server_burim or a.server, a.burim), lidhu(a.server, a.objektiv)
    B, O = Skema(cb), Skema(co)
    # tekstet e tabelave te konfigurimit te objektivit (per te gjetur modulet qe i perdor klienti)
    tekst_ref = []
    for t in TABELA_REFERENCE:
        if ('dbo', t) in O.tabelat:
            kol = [k for k, v in O.kolonat[('dbo', t)].items() if v['tip'] in ('varchar', 'nvarchar', 'char', 'nchar', 'text', 'ntext')]
            if kol:
                for i in range(0, len(kol), 200):
                    pjese = ', '.join(f"CAST({qn(k)} AS nvarchar(max))" for k in kol[i:i + 200]) + ", N''"
                    for r in q(co, f"SELECT CONCAT_WS(N' ', N'', {pjese}) x FROM dbo.{qn(t)}"):
                        tekst_ref.append((r['x'] or '').lower())
    tekst_ref = '\n'.join(tekst_ref)

    raport, sql = [], []
    R = raport.append

    def S(*rreshta):
        sql.extend(rreshta)

    # ---- modulet
    vetem_b = sorted(k for k in B.module if k not in O.module)
    vetem_o = sorted(k for k in O.module if k not in B.module)
    ndryshe, hapesira = [], []
    for k in sorted(set(B.module) & set(O.module)):
        mb, mo = B.module[k], O.module[k]
        # rstrip: sqlcmd i ruan modulit rreshtin bosh para GO, pra fundi i tekstit nuk eshte diference
        if mb['def'].rstrip() == mo['def'].rstrip() and mb['tip'] == mo['tip'] and bool(mb['qi']) == bool(mo['qi']) and bool(mb['an']) == bool(mo['an']):
            continue
        if norm(mb['def']) == norm(mo['def']) and mb['tip'] == mo['tip'] and bool(mb['qi']) == bool(mo['qi']):
            hapesira.append(k)
        else:
            ndryshe.append(k)
    mbeten_o, levizen_o = [], []
    for k in vetem_o:
        emri = k[1].lower()
        (mbeten_o if re.search(r'(?<![\w])' + re.escape(emri) + r'(?![\w])', tekst_ref) else levizen_o).append(k)

    # ---- tabelat / kolonat
    tb_vetem_b = sorted(t for t in B.tabelat if t not in O.tabelat)
    tb_vetem_o = sorted(t for t in O.tabelat if t not in B.tabelat)
    kol_mungon, kol_ndryshe, kol_teper, def_mungon = [], [], [], []
    for t in sorted(B.tabelat & O.tabelat):
        kb, ko = B.kolonat.get(t, {}), O.kolonat.get(t, {})
        for n, c in kb.items():
            if n not in ko:
                kol_mungon.append((t, c))
            elif not kol_njejte(c, ko[n]):
                kol_ndryshe.append((t, c, ko[n]))
            elif c['def'] and norm(c['def']) != norm(ko[n]['def']):
                def_mungon.append((t, c, ko[n]))
        for n, c in ko.items():
            if n not in kb:
                kol_teper.append((t, c))
    # ---- indekset, FK, check
    ind_mungon, ind_teper, fk_mungon, ck_mungon = [], [], [], []
    for t in sorted(B.tabelat):
        ib, io = B.indekset.get(t, {}), O.indekset.get(t, {})
        for s, r in ib.items():
            if s not in io:
                ind_mungon.append((t, r))
        if t in O.tabelat:
            for s, r in io.items():
                if s not in ib:
                    ind_teper.append((t, r))
            for s, r in B.fk.get(t, {}).items():
                if s not in O.fk.get(t, {}):
                    fk_mungon.append((t, r))
            for s, r in B.check.get(t, {}).items():
                if s not in O.check.get(t, {}):
                    ck_mungon.append((t, r))
        else:
            for s, r in B.fk.get(t, {}).items():
                fk_mungon.append((t, r))
            for s, r in B.check.get(t, {}).items():
                ck_mungon.append((t, r))
    tipe_mungon = sorted(k for k in B.tipet if k not in O.tipet)
    tipe_ndryshe = sorted(k for k in B.tipet if k in O.tipet and B.tipet[k] != O.tipet[k])

    # ================= RAPORTI
    R(f'KRAHASIMI I SKEMES {a.burim} (burim) -> {a.objektiv} (objektiv), server {a.server}')
    R('Skema [hequr] perjashtohet ne te dyja anet.\n')
    def lista(titulli, el, fmt=lambda x: f'{x[0]}.{x[1]}'):
        R(f'{titulli}: {len(el)}')
        for x in el:
            R('   ' + fmt(x))
        R('')
    tip = lambda M: (lambda k: f"{k[0]}.{k[1]} ({M.module[k]['tip']})")
    lista('Module vetem ne burim (krijohen)', vetem_b, tip(B))
    lista('Module me tekst tjeter (rikrijohen nga burimi)', ndryshe, tip(B))
    lista('Module qe ndryshojne vetem ne hapesira (rikrijohen)', hapesira, tip(B))
    lista('Module vetem ne objektiv, kalojne ne [hequr]', levizen_o, tip(O))
    lista('Module vetem ne objektiv, MBETEN (i permend konfigurimi i klientit)', mbeten_o, tip(O))
    lista('Tabela vetem ne burim (krijohen)', tb_vetem_b)
    lista('Tabela vetem ne objektiv (mbeten me te dhenat)', tb_vetem_o)
    lista('Kolona qe mungojne (shtohen)', kol_mungon, lambda x: f"{x[0][0]}.{x[0][1]}.{x[1]['em']} {tip_sql(x[1])}")
    lista('Kolona me tip/nullable tjeter (ALTER COLUMN)', kol_ndryshe,
          lambda x: f"{x[0][0]}.{x[0][1]}.{x[1]['em']}: {kol_sql(x[2], False)}  ->  {kol_sql(x[1], False)}")
    lista('Default qe mungojne/ndryshojne', def_mungon, lambda x: f"{x[0][0]}.{x[0][1]}.{x[1]['em']}: {x[2]['def']} -> {x[1]['def']}")
    lista('Kolona vetem ne objektiv (mbeten)', kol_teper,
          lambda x: f"{x[0][0]}.{x[0][1]}.{x[1]['em']} {tip_sql(x[1])} {'NULL' if x[1]['nl'] else 'NOT NULL'}" + (f" DEFAULT {x[1]['def']}" if x[1]['def'] else ''))
    lista('Indekse qe mungojne (krijohen)', ind_mungon, lambda x: f"{x[0][1]}.{x[1]['em']} ({x[1]['celes']})" + (f" INCLUDE ({x[1]['incl']})" if x[1]['incl'] else ''))
    lista('Indekse vetem ne objektiv (mbeten)', ind_teper, lambda x: f"{x[0][1]}.{x[1]['em']} ({x[1]['celes']})" + (f" INCLUDE ({x[1]['incl']})" if x[1]['incl'] else ''))
    lista('FK qe mungojne', fk_mungon, lambda x: f"{x[0][1]}.{x[1]['em']} ({x[1]['kol']}) -> {x[1]['rtb']}")
    lista('Check qe mungojne', ck_mungon, lambda x: f"{x[0][1]}.{x[1]['em']} {x[1]['def']}")
    lista('Tipe tabelash qe mungojne', tipe_mungon)
    lista('Tipe tabelash qe ndryshojne', tipe_ndryshe)

    # ================= SKRIPTI
    S(f'/* Gjeneruar nga alpha/tools/schema-sync/krahaso.py: skema {a.burim} -> {a.objektiv}.',
      '   Nuk fshin te dhena: modulet e teperta kalojne ne skemen [hequr], tabelat/kolonat/indekset e teperta mbeten.',
      f'   Run: sqlcmd -S {a.server} -d {a.objektiv} -C -f 65001 -i <ky skript> -o <log>   (pa -b) */',
      'SET NOCOUNT ON;', 'GO',
      f"IF DB_NAME() <> {lit(a.objektiv)} BEGIN RAISERROR('Ky skript eshte per {a.objektiv}.', 20, 1) WITH LOG; END",
      'GO')
    for s in sorted(B.skemat - O.skemat) + (['hequr'] if levizen_o else []):
        S(f"IF SCHEMA_ID({lit(s)}) IS NULL EXEC('CREATE SCHEMA {qn(s)}');", 'GO')
    if levizen_o:
        S('-- 1. module qe burimi nuk i ka -> [hequr]')
        for k in sorted(levizen_o, key=lambda k: {'TR': 0, 'P': 1, 'V': 2}.get(O.module[k]['tip'], 3)):
            S(f"IF OBJECT_ID({lit(k[0] + '.' + k[1])}) IS NOT NULL AND OBJECT_ID({lit('hequr.' + k[1])}) IS NULL "
              f"ALTER SCHEMA [hequr] TRANSFER {qn(k[0])}.{qn(k[1])};", 'GO')
    if tipe_mungon or tipe_ndryshe:
        S('-- 2. tipe tabelash')
        for k in tipe_mungon + tipe_ndryshe:
            kol = ', '.join(f"{qn(c['name'])} {tip_sql({'tip': c['tip'], 'ml': c['ml'], 'pr': c['pr'], 'sc': c['sc']})} {'NULL' if c['nl'] else 'NOT NULL'}"
                            for c in B.tipet[k])
            if k in tipe_ndryshe:
                S(f"-- KUJDES: tipi {k[0]}.{k[1]} ndryshon; DROP deshton nese e perdor nje procedure (ato rikrijohen me poshte)")
                S(f"IF TYPE_ID({lit(k[0] + '.' + k[1])}) IS NOT NULL DROP TYPE {qn(k[0])}.{qn(k[1])};")
            S(f"CREATE TYPE {qn(k[0])}.{qn(k[1])} AS TABLE ({kol});", 'GO')
    if tb_vetem_b:
        S('-- 3. tabela te reja')
        for t in tb_vetem_b:
            kol = ',\n    '.join(kol_sql(c) for c in B.kolonat[t].values())
            S(f"IF OBJECT_ID({lit(t[0] + '.' + t[1])}, 'U') IS NULL\nCREATE TABLE {qn(t[0])}.{qn(t[1])} (\n    {kol}\n);", 'GO')
    if kol_mungon or kol_ndryshe or def_mungon:
        S('-- 4. kolona')
        for t, c in kol_mungon:
            k = kol_sql(c)
            if not c['nl'] and not c['def'] and not c['komp'] and not c['idn']:
                S(f"-- {c['em']} eshte NOT NULL pa default ne burim: shtohet NULL qe te mos deshtoje me rreshtat ekzistues")
                k = kol_sql(dict(c, nl=True))
            S(f"IF COL_LENGTH({lit(t[0] + '.' + t[1])}, {lit(c['em'])}) IS NULL ALTER TABLE {qn(t[0])}.{qn(t[1])} ADD {k};", 'GO')
        for t, c, o in kol_ndryshe:
            if c['komp'] or o['komp'] or c['idn'] != o['idn']:
                S(f"-- {t[1]}.{c['em']}: ndryshim computed/identity, behet me dore")
                continue
            S(f"ALTER TABLE {qn(t[0])}.{qn(t[1])} ALTER COLUMN {kol_sql(c, False)};", 'GO')
        for t, c, o in def_mungon:
            if o['defem']:
                S(f"ALTER TABLE {qn(t[0])}.{qn(t[1])} DROP CONSTRAINT {qn(o['defem'])};")
            S(f"ALTER TABLE {qn(t[0])}.{qn(t[1])} ADD DEFAULT {c['def']} FOR {qn(c['em'])};", 'GO')
    if ind_mungon:
        S('-- 5. indekse (PK/UQ te parat)')
        for t, r in sorted(ind_mungon, key=lambda x: (not (x[1]['pk'] or x[1]['uq']), x[1]['tip'] != 'CLUSTERED')):
            S(ind_sql(t[0], t[1], r), 'GO')
    if fk_mungon or ck_mungon:
        S('-- 6. FK dhe check (WITH NOCHECK: nuk kontrollohen rreshtat ekzistues)')
        for t, r in fk_mungon:
            S(f"IF OBJECT_ID({lit(t[0] + '.' + r['em'])}) IS NULL ALTER TABLE {qn(t[0])}.{qn(t[1])} WITH NOCHECK ADD CONSTRAINT {qn(r['em'])} "
              f"FOREIGN KEY ({r['kol']}) REFERENCES {qn(r['rsk'])}.{qn(r['rtb'])} ({r['rkol']})"
              + (f" ON DELETE {r['del'].replace('_', ' ')}" if r['del'] != 'NO_ACTION' else '')
              + (f" ON UPDATE {r['upd'].replace('_', ' ')}" if r['upd'] != 'NO_ACTION' else '') + ';', 'GO')
        for t, r in ck_mungon:
            S(f"IF OBJECT_ID({lit(t[0] + '.' + r['em'])}) IS NULL ALTER TABLE {qn(t[0])}.{qn(t[1])} WITH NOCHECK ADD CONSTRAINT {qn(r['em'])} CHECK {r['def']};", 'GO')
    mod = rendit_module(vetem_b + ndryshe + hapesira, B)
    if mod:
        S('-- 7. module (tekst i plote nga burimi)')
        for k in mod:
            m = B.module[k]
            if re.search(r'^\s*GO\s*$', m['def'], re.M | re.I):
                S(f"-- KUJDES: {k[0]}.{k[1]} ka nje rresht 'GO' brenda tekstit; krijohet me EXEC")
            S(f"IF OBJECT_ID({lit(k[0] + '.' + k[1])}) IS NOT NULL DROP {EMRI_TIPIT[O.module[k]['tip'] if k in O.module else m['tip']]} {qn(k[0])}.{qn(k[1])};",
              'GO',
              f"SET ANSI_NULLS {'ON' if m['an'] else 'OFF'};", f"SET QUOTED_IDENTIFIER {'ON' if m['qi'] else 'OFF'};", 'GO')
            if re.search(r'^\s*GO\s*$', m['def'], re.M | re.I):
                S(f"EXEC({lit(m['def'])});", 'GO')
            else:
                S(m['def'].rstrip(), 'GO')
        S('SET ANSI_NULLS ON;', 'SET QUOTED_IDENTIFIER ON;', 'GO')
    S("PRINT 'Perfundoi. Rinisni krahaso.py per te pare cfare ka mbetur.';", 'GO')

    os.makedirs(os.path.dirname(os.path.abspath(a.dalja)), exist_ok=True)
    # newline='': tekstet e moduleve shkruhen bajt per bajt (CRLF/LF si ne burim), perndryshe CRLF behet CR CR LF
    with open(a.dalja + '-raport.txt', 'w', encoding='utf-8', newline='') as f:
        f.write('\r\n'.join(raport) + '\r\n')
    with open(a.dalja + '.sql', 'w', encoding='utf-8-sig', newline='') as f:
        f.write('\r\n'.join(sql) + '\r\n')
    print(f"module: +{len(vetem_b)} ~{len(ndryshe)} hapesira {len(hapesira)} ->hequr {len(levizen_o)} mbeten {len(mbeten_o)} | "
          f"tabela +{len(tb_vetem_b)} teper {len(tb_vetem_o)} | kolona +{len(kol_mungon)} ~{len(kol_ndryshe)} teper {len(kol_teper)} def {len(def_mungon)} | "
          f"indekse +{len(ind_mungon)} teper {len(ind_teper)} | fk +{len(fk_mungon)} ck +{len(ck_mungon)} | tipe +{len(tipe_mungon)} ~{len(tipe_ndryshe)}")


if __name__ == '__main__':
    main()
