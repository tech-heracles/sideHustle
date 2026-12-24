using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Globalization;
using System.Linq;
using Avec.Infrastructure.Data.AdoNet;
using DbCore.IMBUtils.DataBase;

namespace DbCore.DbInventari
{
    /// <summary>Gabim qe i shfaqet perdoruesit i pandryshuar.</summary>
    public sealed class GabimNdryshimTvsh : Exception
    {
        public GabimNdryshimTvsh(string mesazhi) : base(mesazhi) { }
    }

    public sealed class NivelTvsh
    {
        public int Id;
        public string Kodi, Pershkrimi;
        public decimal Norma;
        public string Emri => Kodi + " (" + Norma.ToString("0.##", CultureInfo.InvariantCulture) + "%)";
    }

    /// <summary>Artikujt qe preken: niveli "nga", filtrat dhe zgjedhja. Idte = null: te gjithe sipas filtrit.</summary>
    [Serializable]
    public sealed class ZgjedhjaTvsh
    {
        public int IdNdermarrje, IdPerdoruesi, IdNga, IdNe;
        public string Kerkimi;
        public int? Grupi1, Grupi2, Grupi3;
        public List<int> Idte;
        /// <summary>true: cmimi me TVSH mbetet; false: cmimi pa TVSH mbetet.</summary>
        public bool MbetetMeTvsh;
    }

    public sealed class NdryshimiFundit
    {
        public int Id, NrArtikuj, NrCmime;
        public string Nga, Ne;
        public bool MbetetMeTvsh;
        public DateTime Data;
    }

    /// <summary>
    /// Ndryshimi ne mase i nivelit te TVSH-se te artikujve (p.sh. 20% -> 21% nga 1 janari 2027), me kthim mbrapsht.
    /// <para>Cmimet: T_CMIMARTIKULLI.CMIMI/CMIMI2 ruhen pa TVSH dhe cmimi me TVSH llogaritet nga niveli i artikullit; vetem te nivelet
    /// e cmimit "me TVSH" (BRUTONETONIVELCMIMI = 1) numri i ruajtur eshte me TVSH (keshtu i lexon edhe sinkronizimi me AVEC POS).
    /// Prandaj ne secilen menyre rillogariten vetem cmimet qe duhet te ndryshojne.</para>
    /// <para>Artikulli pa nivel te vetin (IDTVSH NULL) merr nivelin e ndermarrjes. Dokumentet nuk preken: rreshtat e tyre kane
    /// nivelin dhe vlerat e veta. Norma e nje niveli ekzistues nuk ndryshohet kurre.</para>
    /// </summary>
    public static class NdryshimTvsh
    {
        public const int ArtikujPerFaqe = 100;
        private const int KohaMax = 600;

        /// <summary>Normat qe ofrohen per krijim kur ndermarrja nuk i ka.</summary>
        public static readonly decimal[] NormatELigjit = { 21, 10, 6 };

        /// <summary>Nga kjo date norma standarde eshte 21% (ligji 126/2026).</summary>
        public static readonly DateTime FillimiI21 = new DateTime(2027, 1, 1);

        // artikujt e zgjedhur: aktive ose jo, por jo te fshire; vetem ata qe perdoruesi ka te drejte t'i shohe
        private const string Burimi = @"
FROM dbo.T_ARTIKULLI a
WHERE a.IDNDERMARJE = @nd AND a.IDSTATUSDOK <> 2 AND a.LLOJIART = 0
  AND (a.IDTVSH = @nga OR (NULLIF(a.IDTVSH, 0) IS NULL AND @nga = (SELECT n.NIVELTVSH FROM dbo.T_NDERMARJE n WHERE n.IDNDERMARJE = @nd)))
  AND (@k IS NULL OR a.KODARTIKULLI LIKE @k ESCAPE '~' OR a.PERSHKRIMARTIKULLI LIKE @k ESCAPE '~')
  AND (@g1 IS NULL OR a.KODIFIKIMI1ARTIKULLI = @g1) AND (@g2 IS NULL OR a.KODIFIKIMI2ARTIKULLI = @g2) AND (@g3 IS NULL OR a.KODIFIKIMI3ARTIKULLI = @g3)
  AND (NOT EXISTS (SELECT 1 FROM dbo.T_LIDHJEAUTORIZIM l JOIN dbo.T_LLOJBUXHETI b ON b.IDLLOJBUXHETI = l.IDLLOJI
                   WHERE b.KODLLOJBUXHETI = 'Artikulli' AND l.IDSTATUSDOK = 1 AND l.IDLIDHESE = a.IDARTIKULLI)
       OR EXISTS (SELECT 1 FROM dbo.T_LIDHJEAUTORIZIM l JOIN dbo.T_LLOJBUXHETI b ON b.IDLLOJBUXHETI = l.IDLLOJI
                  JOIN dbo.T_AUTORIZIMTRUPI t ON t.IDAUTORIZIMKOKA = l.IDAUTORIZIMEKOKA AND t.IDPERDORUESI = @pd
                  WHERE b.KODLLOJBUXHETI = 'Artikulli' AND l.IDSTATUSDOK = 1 AND l.IDLIDHESE = a.IDARTIKULLI))
";

        // cmimet e shitjes qe vlejne sot ose me vone dhe qe ndryshojne ne menyren e zgjedhur. Niveli '1' merret edhe kur eshte cmim
        // blerjeje, nese ndermarrja sinkronizohet me AVEC POS: ai eshte cmimi baze i shitjes ne POS.
        private const string Cmimet = @"
FROM dbo.T_CMIMARTIKULLI c
JOIN #zgj z ON z.ID = c.IDARTIKULLI
JOIN dbo.T_NIVELCMIMI n ON n.IDNIVELCMIMI = c.IDNIVELCMIMI
WHERE c.IDSTATUSDOK <> 2 AND n.IDSTATUSDOK <> 2 AND c.DTMBARIMIT >= CAST(GETDATE() AS date) AND (c.CMIMI <> 0 OR c.CMIMI2 <> 0)
  AND ISNULL(n.BRUTONETONIVELCMIMI, 0) = CASE WHEN @meTvsh = 1 THEN 0 ELSE 1 END
  AND (n.LLOJINIVELCMIMI = 0 OR (LTRIM(RTRIM(n.KODNIVELCMIMI)) = '1' AND EXISTS (SELECT 1 FROM dbo.T_INTEGRIM_FIREBASE f WHERE f.IDNDERMARJE = @nd)))
";

        // ===================== Leximi =====================

        public static List<NivelTvsh> Nivelet(int idNdermarrje)
        {
            using (SqlConnection db = Hap())
                return Nivelet(db, null, idNdermarrje);
        }

        private static List<NivelTvsh> Nivelet(SqlConnection db, SqlTransaction tr, int idNdermarrje) =>
            Tabela(db, tr, @"SELECT IDTAKSA, KODI, PERSHKRIMI, NORMAPERQINDJE FROM dbo.T_TAKSAT
WHERE IDNDERM = @nd AND IDLLOJTAKSE = @lloji AND IDSTATUSDOK <> 2 AND AKTIV = 1 ORDER BY NORMAPERQINDJE DESC, KODI",
                P("@nd", idNdermarrje), P("@lloji", (int)DbRegjistrim.LlojTakse.Nivel_Tvsh)).AsEnumerable()
            .Select(r => new NivelTvsh
            {
                Id = Convert.ToInt32(r["IDTAKSA"]),
                Kodi = Convert.ToString(r["KODI"]).Trim(),
                Pershkrimi = Convert.ToString(r["PERSHKRIMI"]).Trim(),
                Norma = r["NORMAPERQINDJE"] == DBNull.Value ? 0 : Convert.ToDecimal(r["NORMAPERQINDJE"]),
            }).ToList();

        /// <summary>Niveli i TVSH-se i vete ndermarrjes; 0 kur nuk ka.</summary>
        public static int NiveliNdermarrjes(int idNdermarrje)
        {
            using (SqlConnection db = Hap())
                return Convert.ToInt32(Skalar(db, null, "SELECT NIVELTVSH FROM dbo.T_NDERMARJE WHERE IDNDERMARJE = @nd", P("@nd", idNdermarrje)) ?? 0);
        }

        /// <summary>Klientet me nivelin e dhene si nivel te vetin: nuk ndryshohen nga kjo faqe.</summary>
        public static int KlienteMeNivel(int idNdermarrje, int idNiveli)
        {
            using (SqlConnection db = Hap())
                return Convert.ToInt32(Skalar(db, null, "SELECT COUNT(*) FROM dbo.T_KLIENTFURNITOR WHERE IDNDERMARJE = @nd AND IDTVSH = @t AND IDSTATUSDOK <> 2",
                    P("@nd", idNdermarrje), P("@t", idNiveli)));
        }

        /// <summary>Grupimet e artikujve sipas llojit (1, 2 ose 3): IDKODIFIKIMI, EMRI.</summary>
        public static DataTable Grupet(int idNdermarrje, int lloji)
        {
            using (SqlConnection db = Hap())
                return Tabela(db, null, @"SELECT IDKODIFIKIMI, EMRI = LTRIM(RTRIM(KODKODIFIKIMI)) + ' - ' + ISNULL(PERSHKRIMKODIFIKIMI, '')
FROM dbo.T_KODIFIKIMARTIKULLI WHERE IDNDERMARJE = @nd AND LLOJKODIFIKIMI = @l AND IDSTATUSDOK <> 2 AND ISNULL(LLOJARTIKULLI, 0) = 0 ORDER BY KODKODIFIKIMI",
                    P("@nd", idNdermarrje), P("@l", lloji));
        }

        /// <summary>Nje faqe e listes (faqja nga 1) dhe numri i artikujve sipas filtrit (pa zgjedhjen).</summary>
        public static DataTable Lista(ZgjedhjaTvsh z, int faqja, out int gjithsej)
        {
            using (SqlConnection db = Hap())
            {
                gjithsej = Convert.ToInt32(Skalar(db, null, "SELECT COUNT(*) " + Burimi, Filtrat(z)));
                return Tabela(db, null, @"
SELECT a.IDARTIKULLI, KODI = a.KODARTIKULLI, EMRI = a.PERSHKRIMARTIKULLI, a.AKTIV, GRUPI = k.PERSHKRIMKODIFIKIMI, INDERMARRJES = CASE WHEN NULLIF(a.IDTVSH, 0) IS NULL THEN 1 ELSE 0 END,
       p.CMIMI, METVSH = p.BRUTONETONIVELCMIMI, NIVELICMIMIT = p.KODNIVELCMIMI
FROM (SELECT a.IDARTIKULLI " + Burimi + @" ORDER BY a.KODARTIKULLI, a.IDARTIKULLI OFFSET @kapercen ROWS FETCH NEXT @merr ROWS ONLY) f
JOIN dbo.T_ARTIKULLI a ON a.IDARTIKULLI = f.IDARTIKULLI
LEFT JOIN dbo.T_KODIFIKIMARTIKULLI k ON k.IDKODIFIKIMI = a.KODIFIKIMI1ARTIKULLI
OUTER APPLY (SELECT TOP (1) c.CMIMI, n.BRUTONETONIVELCMIMI, KODNIVELCMIMI = LTRIM(RTRIM(n.KODNIVELCMIMI))
             FROM dbo.T_CMIMARTIKULLI c JOIN dbo.T_NIVELCMIMI n ON n.IDNIVELCMIMI = c.IDNIVELCMIMI AND n.IDSTATUSDOK <> 2
             WHERE c.IDARTIKULLI = a.IDARTIKULLI AND c.IDSTATUSDOK <> 2 AND c.IdDetajim IS NULL
               AND CAST(GETDATE() AS date) BETWEEN CAST(c.DTFILLIMIT AS date) AND CAST(c.DTMBARIMIT AS date)
               AND (n.LLOJINIVELCMIMI = 0 OR LTRIM(RTRIM(n.KODNIVELCMIMI)) = '1')
             ORDER BY CASE WHEN LTRIM(RTRIM(n.KODNIVELCMIMI)) = '1' THEN 0 ELSE 1 END, n.PRIORITETINIVELCMIMI, c.SASIMIN, c.DTFILLIMIT DESC) p
ORDER BY a.KODARTIKULLI, a.IDARTIKULLI", Filtrat(z, P("@kapercen", (faqja - 1) * ArtikujPerFaqe), P("@merr", ArtikujPerFaqe)));
            }
        }

        /// <summary>Sa artikuj dhe sa cmime do te ndryshonin.</summary>
        public static void Numero(ZgjedhjaTvsh z, out int artikuj, out int cmime)
        {
            using (SqlConnection db = Hap())
            using (SqlTransaction tr = db.BeginTransaction())
            {
                KontrolloNivelet(db, tr, z, out _, out _);
                artikuj = MbushZgjedhjen(db, tr, z);
                cmime = Convert.ToInt32(Skalar(db, tr, "SELECT COUNT(*) " + Cmimet, P("@nd", z.IdNdermarrje), P("@meTvsh", z.MbetetMeTvsh)));
            }
        }

        // ===================== Ndryshimi =====================

        /// <summary>Krijon nivelin me normen e dhene si kopje te nivelit burim (llogarite, konfigurimi).</summary>
        public static NivelTvsh KrijoNivel(int idNdermarrje, int idBurimi, decimal norma, int idPerdoruesi)
        {
            if (!NormatELigjit.Contains(norma))
                throw new GabimNdryshimTvsh("Kjo normë nuk mund të krijohet nga kjo faqe.");
            using (SqlConnection db = Hap())
            using (SqlTransaction tr = db.BeginTransaction())
            {
                Kyc(db, tr, idNdermarrje);
                List<NivelTvsh> nivelet = Nivelet(db, tr, idNdermarrje);
                NivelTvsh ekziston = nivelet.FirstOrDefault(n => n.Norma == norma);
                if (ekziston != null)
                    return ekziston;
                if (nivelet.All(n => n.Id != idBurimi))
                    throw new GabimNdryshimTvsh("Zgjidhni një nivel burim.");
                string n0 = norma.ToString("0.##", CultureInfo.InvariantCulture), kodi = "Nivel " + n0;
                // nje nivel joaktiv ose me norme tjeter mund ta kete zene kodin
                for (int i = 2; Skalar(db, tr, "SELECT TOP (1) 1 FROM dbo.T_TAKSAT WHERE IDNDERM = @nd AND KODI = @k AND IDSTATUSDOK <> 2", P("@nd", idNdermarrje), P("@k", kodi)) != null; i++)
                    kodi = "Nivel " + n0 + "-" + i;
                int id = Convert.ToInt32(Skalar(db, tr, @"
INSERT dbo.T_TAKSAT (KODI, PERSHKRIMI, NORMAPERQINDJE, IDNDERM, LLOGARID, LLOGARIK, IDLLOJTAKSE, NJESI, IDPERDORUESI, IDKONFIG,
                     IDSTATUSDOK, DTKRIJIMI, AKTIV, LLOGARIDOG, EPERJASHTUAR, APLIKOTVSHNEFLETEDOGANORE, FURNIZIMEZERO, ShitjePaTvshTaksa, TIPIIPERJASHTIMIT)
SELECT @k, @p, @n, IDNDERM, LLOGARID, LLOGARIK, IDLLOJTAKSE, NJESI, @pd, IDKONFIG, 1, GETDATE(), 1, LLOGARIDOG, 0, APLIKOTVSHNEFLETEDOGANORE, 0, 0, NULL
FROM dbo.T_TAKSAT WHERE IDTAKSA = @burimi AND IDNDERM = @nd;
SELECT CAST(SCOPE_IDENTITY() AS int);",
                    P("@k", kodi), P("@p", "Nivel tvsh " + n0 + "%"), P("@n", norma), P("@pd", idPerdoruesi), P("@burimi", idBurimi), P("@nd", idNdermarrje)));
                tr.Commit();
                return new NivelTvsh { Id = id, Kodi = kodi, Norma = norma, Pershkrimi = "Nivel tvsh " + n0 + "%" };
            }
        }

        /// <summary>
        /// I kalon artikujt e zgjedhur te niveli i ri, ne nje transaksion te vetem. Kur numrat nuk jane me ata qe perdoruesi konfirmoi
        /// (dikush ndryshoi artikujt nderkohe) nuk ndryshon asgje.
        /// </summary>
        public static int Ndrysho(ZgjedhjaTvsh z, int artikujTeKonfirmuar, int cmimeTeKonfirmuara)
        {
            using (SqlConnection db = Hap())
            using (SqlTransaction tr = db.BeginTransaction())
            {
                Kyc(db, tr, z.IdNdermarrje);
                KontrolloNivelet(db, tr, z, out NivelTvsh nga, out NivelTvsh ne);
                int artikuj = MbushZgjedhjen(db, tr, z);
                // cmimet lexohen dhe kycen ketu, qe te ruhen saktesisht ato qe zevendesohen
                decimal f1 = 100 + nga.Norma, f2 = 100 + ne.Norma;
                Exec(db, tr, "CREATE TABLE #cm (ID numeric(18,0) PRIMARY KEY, IDARTIKULLI numeric(18,0) NOT NULL, V1 decimal(18,8) NOT NULL, V2 decimal(18,8) NOT NULL, R1 decimal(18,8) NOT NULL, R2 decimal(18,8) NOT NULL);");
                int cmime = Exec(db, tr, @"
INSERT #cm SELECT c.IDCMIMARTIKULLI, c.IDARTIKULLI, c.CMIMI, c.CMIMI2, ROUND(c.CMIMI * @shumezo / @pjesto, 8), ROUND(c.CMIMI2 * @shumezo / @pjesto, 8)" + Cmimet.Replace("dbo.T_CMIMARTIKULLI c", "dbo.T_CMIMARTIKULLI c WITH (UPDLOCK, HOLDLOCK)"),
                    P("@nd", z.IdNdermarrje), P("@meTvsh", z.MbetetMeTvsh), D("@shumezo", z.MbetetMeTvsh ? f1 : f2), D("@pjesto", z.MbetetMeTvsh ? f2 : f1));
                if (artikuj == 0)
                    throw new GabimNdryshimTvsh("Asnjë artikull i zgjedhur nuk ka më nivelin " + nga.Emri + ".");
                if (artikuj != artikujTeKonfirmuar || cmime != cmimeTeKonfirmuara)
                    throw new GabimNdryshimTvsh("Artikujt ose çmimet ndryshuan ndërkohë. Nuk u ndryshua asgjë: kontrolloni zgjedhjen dhe provoni përsëri.");

                Exec(db, tr, @"
DECLARE @id int;
INSERT dbo.T_ARTIKUJ_NDRYSHIMTVSH (IDNDERMARJE, IDTVSHNGA, IDTVSHNE, NORMANGA, NORMANE, MENYRA, NRARTIKUJ, NRCMIME, IDPERDORUESI)
VALUES (@nd, @nga, @ne, @n1, @n2, CASE WHEN @meTvsh = 1 THEN 'M' ELSE 'P' END, @artikuj, @cmime, @pd);
SET @id = SCOPE_IDENTITY();
INSERT dbo.T_ARTIKUJ_NDRYSHIMTVSH_TRUPI (IDNDRYSHIMI, IDARTIKULLI, IDTVSHVJETER) SELECT @id, ID, IDTVSH FROM #zgj;
INSERT dbo.T_ARTIKUJ_NDRYSHIMTVSH_CMIMI (IDNDRYSHIMI, IDCMIMARTIKULLI, IDARTIKULLI, CMIMIVJETER, CMIMI2VJETER, CMIMIRI, CMIMI2RI) SELECT @id, ID, IDARTIKULLI, V1, V2, R1, R2 FROM #cm;
UPDATE a SET IDTVSH = @ne, DTMODIFIKIMI = GETDATE(), IDPERDORUESI = @pd FROM dbo.T_ARTIKULLI a JOIN #zgj z ON z.ID = a.IDARTIKULLI;
UPDATE c SET CMIMI = m.R1, CMIMI2 = m.R2, DTMODIFIKIMI = GETDATE(), IDPERDORUESI = @pd FROM dbo.T_CMIMARTIKULLI c JOIN #cm m ON m.ID = c.IDCMIMARTIKULLI;",
                    P("@nd", z.IdNdermarrje), P("@nga", nga.Id), P("@ne", ne.Id), D("@n1", nga.Norma), D("@n2", ne.Norma), P("@meTvsh", z.MbetetMeTvsh),
                    P("@artikuj", artikuj), P("@cmime", cmime), P("@pd", z.IdPerdoruesi));
                tr.Commit();
                return artikuj;
            }
        }

        /// <summary>Ndryshimi me i fundit i ndermarrjes qe nuk eshte kthyer; null kur nuk ka.</summary>
        public static NdryshimiFundit Fundit(int idNdermarrje)
        {
            using (SqlConnection db = Hap())
            {
                DataRow r = Tabela(db, null, @"SELECT TOP (1) d.ID, d.NRARTIKUJ, d.NRCMIME, d.MENYRA, d.DTKRIJIMI, d.NORMANGA, d.NORMANE, NGA = t1.KODI, NE = t2.KODI
FROM dbo.T_ARTIKUJ_NDRYSHIMTVSH d LEFT JOIN dbo.T_TAKSAT t1 ON t1.IDTAKSA = d.IDTVSHNGA LEFT JOIN dbo.T_TAKSAT t2 ON t2.IDTAKSA = d.IDTVSHNE
WHERE d.IDNDERMARJE = @nd AND d.DTKTHIMI IS NULL ORDER BY d.ID DESC", P("@nd", idNdermarrje)).AsEnumerable().FirstOrDefault();
                return r == null ? null : new NdryshimiFundit
                {
                    Id = (int)r["ID"], NrArtikuj = (int)r["NRARTIKUJ"], NrCmime = (int)r["NRCMIME"], MbetetMeTvsh = (string)r["MENYRA"] == "M", Data = (DateTime)r["DTKRIJIMI"],
                    Nga = new NivelTvsh { Kodi = Convert.ToString(r["NGA"]).Trim(), Norma = (decimal)r["NORMANGA"] }.Emri,
                    Ne = new NivelTvsh { Kodi = Convert.ToString(r["NE"]).Trim(), Norma = (decimal)r["NORMANE"] }.Emri,
                };
            }
        }

        /// <summary>
        /// U kthen artikujve nivelin dhe cmimet qe kishin para ndryshimit. Mbeten si jane artikujt e fshire dhe ata qe nderkohe kane
        /// marre nivel tjeter ose ndonje nga cmimet e ndryshuara eshte prekur perseri.
        /// </summary>
        public static int Kthe(int idNdermarrje, int idNdryshimi, int idPerdoruesi, out int teAnashkaluar)
        {
            using (SqlConnection db = Hap())
            using (SqlTransaction tr = db.BeginTransaction())
            {
                Kyc(db, tr, idNdermarrje);
                DataRow r = Tabela(db, tr, @"
IF @id <> ISNULL((SELECT MAX(ID) FROM dbo.T_ARTIKUJ_NDRYSHIMTVSH WHERE IDNDERMARJE = @nd AND DTKTHIMI IS NULL), 0)
    SELECT KTHYER = -1, GJITHSEJ = 0;
ELSE
BEGIN
    SET NOCOUNT ON;
    CREATE TABLE #k (ID numeric(18,0) PRIMARY KEY, IDTVSH numeric(18,0) NULL);
    INSERT #k
    SELECT t.IDARTIKULLI, t.IDTVSHVJETER
    FROM dbo.T_ARTIKUJ_NDRYSHIMTVSH d
    JOIN dbo.T_ARTIKUJ_NDRYSHIMTVSH_TRUPI t ON t.IDNDRYSHIMI = d.ID
    JOIN dbo.T_ARTIKULLI a WITH (UPDLOCK, HOLDLOCK) ON a.IDARTIKULLI = t.IDARTIKULLI AND a.IDTVSH = d.IDTVSHNE AND a.IDSTATUSDOK <> 2
    WHERE d.ID = @id AND d.IDNDERMARJE = @nd
      AND NOT EXISTS (SELECT 1 FROM dbo.T_ARTIKUJ_NDRYSHIMTVSH_CMIMI m LEFT JOIN dbo.T_CMIMARTIKULLI c WITH (UPDLOCK, HOLDLOCK) ON c.IDCMIMARTIKULLI = m.IDCMIMARTIKULLI
                      WHERE m.IDNDRYSHIMI = t.IDNDRYSHIMI AND m.IDARTIKULLI = t.IDARTIKULLI
                        AND (c.IDCMIMARTIKULLI IS NULL OR c.IDSTATUSDOK = 2 OR c.CMIMI <> m.CMIMIRI OR c.CMIMI2 <> m.CMIMI2RI));
    DECLARE @n int = (SELECT COUNT(*) FROM #k);
    UPDATE c SET CMIMI = m.CMIMIVJETER, CMIMI2 = m.CMIMI2VJETER, DTMODIFIKIMI = GETDATE(), IDPERDORUESI = @pd
    FROM dbo.T_CMIMARTIKULLI c JOIN dbo.T_ARTIKUJ_NDRYSHIMTVSH_CMIMI m ON m.IDCMIMARTIKULLI = c.IDCMIMARTIKULLI AND m.IDNDRYSHIMI = @id JOIN #k k ON k.ID = m.IDARTIKULLI;
    UPDATE a SET IDTVSH = k.IDTVSH, DTMODIFIKIMI = GETDATE(), IDPERDORUESI = @pd FROM dbo.T_ARTIKULLI a JOIN #k k ON k.ID = a.IDARTIKULLI;
    UPDATE dbo.T_ARTIKUJ_NDRYSHIMTVSH SET DTKTHIMI = GETDATE(), IDPERDORUESIKTHIMI = @pd, NRKTHYER = @n WHERE ID = @id;
    SELECT KTHYER = @n, GJITHSEJ = NRARTIKUJ FROM dbo.T_ARTIKUJ_NDRYSHIMTVSH WHERE ID = @id;
END", P("@id", idNdryshimi), P("@nd", idNdermarrje), P("@pd", idPerdoruesi)).Rows[0];
                int kthyer = Convert.ToInt32(r["KTHYER"]);
                if (kthyer < 0)
                    throw new GabimNdryshimTvsh("Ky ndryshim është kthyer tashmë ose nuk është më i fundit.");
                teAnashkaluar = Convert.ToInt32(r["GJITHSEJ"]) - kthyer;
                tr.Commit();
                return kthyer;
            }
        }

        // ===================== Ndihmese =====================

        private static void KontrolloNivelet(SqlConnection db, SqlTransaction tr, ZgjedhjaTvsh z, out NivelTvsh nga, out NivelTvsh ne)
        {
            List<NivelTvsh> nivelet = Nivelet(db, tr, z.IdNdermarrje);
            nga = nivelet.FirstOrDefault(n => n.Id == z.IdNga);
            ne = nivelet.FirstOrDefault(n => n.Id == z.IdNe);
            if (nga == null || ne == null)
                throw new GabimNdryshimTvsh("Zgjidhni nivelin e tanishëm dhe nivelin e ri.");
            if (nga.Id == ne.Id)
                throw new GabimNdryshimTvsh("Niveli i ri është i njëjtë me të tanishmin.");
        }

        // #zgj: artikujt e zgjedhur qe e kane ende nivelin "nga", me nivelin e ruajtur (NULL = i ndermarrjes)
        private static int MbushZgjedhjen(SqlConnection db, SqlTransaction tr, ZgjedhjaTvsh z)
        {
            Exec(db, tr, "CREATE TABLE #ide (ID numeric(18,0) PRIMARY KEY); CREATE TABLE #zgj (ID numeric(18,0) PRIMARY KEY, IDTVSH numeric(18,0) NULL);");
            if (z.Idte != null)
            {
                var ide = new DataTable();
                ide.Columns.Add("ID", typeof(decimal));
                foreach (int id in z.Idte.Distinct())
                    ide.Rows.Add((decimal)id);
                using (var kopjo = new SqlBulkCopy(db, SqlBulkCopyOptions.Default, tr) { DestinationTableName = "#ide" })
                    kopjo.WriteToServer(ide);
            }
            return Exec(db, tr, "INSERT #zgj SELECT a.IDARTIKULLI, a.IDTVSH " + Burimi.Replace("dbo.T_ARTIKULLI a", "dbo.T_ARTIKULLI a WITH (UPDLOCK)")
                + (z.Idte != null ? " AND a.IDARTIKULLI IN (SELECT ID FROM #ide)" : ""), Filtrat(z));
        }

        private static SqlParameter[] Filtrat(ZgjedhjaTvsh z, params SqlParameter[] tjera)
        {
            string k = (z.Kerkimi ?? "").Trim();
            if (k != "")
                k = "%" + k.Replace("~", "~~").Replace("%", "~%").Replace("_", "~_").Replace("[", "~[") + "%";
            return new[] { P("@nd", z.IdNdermarrje), P("@pd", z.IdPerdoruesi), P("@nga", z.IdNga), new SqlParameter("@k", SqlDbType.NVarChar, 400) { Value = k == "" ? (object)DBNull.Value : k },
                I("@g1", z.Grupi1), I("@g2", z.Grupi2), I("@g3", z.Grupi3) }.Concat(tjera).ToArray();
        }

        // dy ndryshime ne mase te se njejtes ndermarrje nuk ekzekutohen njekohesisht
        private static void Kyc(SqlConnection db, SqlTransaction tr, int idNdermarrje)
        {
            int r = Convert.ToInt32(Skalar(db, tr, "DECLARE @r int; EXEC @r = sp_getapplock @Resource = @emri, @LockMode = 'Exclusive', @LockOwner = 'Transaction', @LockTimeout = 5000; SELECT @r;",
                P("@emri", "avec-ndryshim-tvsh-" + idNdermarrje)));
            if (r < 0)
                throw new GabimNdryshimTvsh("Një ndryshim tjetër i TVSH-së po ekzekutohet. Provoni përsëri pas pak.");
        }

        private static SqlConnection Hap()
        {
            var db = new SqlConnection(new SqlConnectionStringBuilder(ConnectionStringsManager.Instance.GetConnectionString(MyConnectionsManager.GetSelectedConNameServer())) { Enlist = false }.ConnectionString);
            db.Open();
            return db;
        }

        private static SqlParameter P(string emri, object vlera) => new SqlParameter(emri, vlera ?? DBNull.Value);
        private static SqlParameter I(string emri, int? vlera) => new SqlParameter(emri, SqlDbType.Int) { Value = (object)vlera ?? DBNull.Value };
        private static SqlParameter D(string emri, decimal vlera) => new SqlParameter(emri, SqlDbType.Decimal) { Precision = 9, Scale = 4, Value = vlera };

        private static SqlCommand Komanda(SqlConnection db, SqlTransaction tr, string sql, SqlParameter[] p)
        {
            var cmd = new SqlCommand(sql, db, tr) { CommandTimeout = KohaMax };
            cmd.Parameters.AddRange(p);
            return cmd;
        }

        private static DataTable Tabela(SqlConnection db, SqlTransaction tr, string sql, params SqlParameter[] p)
        {
            using (SqlCommand cmd = Komanda(db, tr, sql, p))
            using (var ad = new SqlDataAdapter(cmd))
            {
                var t = new DataTable();
                ad.Fill(t);
                return t;
            }
        }

        private static object Skalar(SqlConnection db, SqlTransaction tr, string sql, params SqlParameter[] p)
        {
            using (SqlCommand cmd = Komanda(db, tr, sql, p))
            {
                object o = cmd.ExecuteScalar();
                return o == DBNull.Value ? null : o;
            }
        }

        private static int Exec(SqlConnection db, SqlTransaction tr, string sql, params SqlParameter[] p)
        {
            using (SqlCommand cmd = Komanda(db, tr, sql, p))
                return cmd.ExecuteNonQuery();
        }
    }
}
