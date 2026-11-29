using System;
using System.Collections.Concurrent;
using System.Collections.Generic;
using System.Configuration;
using System.Data.Linq;
using System.Data.Linq.Mapping;
using System.Data.SqlClient;
using System.Linq;
using System.Reflection;
using System.Text.RegularExpressions;
using DevExpress.Data.Linq;

namespace PlatinumWeb.Helpers
{
    /// <summary>
    /// Lista e klienteve/furnitoreve (Shto_KlientFurnitor.aspx) ne "server mode": grida pyet SQL Server-in vetem per faqen
    /// qe shihet, ne vend qe te lexoje te gjithe klientet ne nje DataTable ne Session. Burimi eshte funksioni
    /// dbo.fn_T_KLIENTFURNITOR_ListaServerMode (optimizim 33), qe kthen te gjitha kolonat qe mund te ktheje
    /// prc_T_KLIENTFURNITOR_ktheKFNdermarrjesAndAutorizimeDTFiltered. Perdoret vetem kur funksioni ekziston, appSetting
    /// "KlientetServerMode" nuk eshte "false" dhe te gjitha kolonat e dukshme te konfigurimit te grides ekzistojne ne funksion;
    /// perndryshe faqja ndjek rrugen e vjeter.
    /// </summary>
    public static class KlientetServerMode
    {
        private const string Funksioni = "dbo.fn_T_KLIENTFURNITOR_ListaServerMode";
        private static readonly ConcurrentDictionary<string, Tuple<bool, DateTime>> ekzistonFunksioni =
            new ConcurrentDictionary<string, Tuple<bool, DateTime>>();
        private static readonly TimeSpan JetegjatesiaKontrollit = TimeSpan.FromMinutes(5);
        private static readonly HashSet<string> kolonat = new HashSet<string>(
            typeof(KlientListaRresht).GetProperties().Select(p => p.Name), StringComparer.Ordinal);

        public static bool LejohetNgaKonfigurimi
        {
            get
            {
                var v = ConfigurationManager.AppSettings["KlientetServerMode"];
                return !string.Equals(v, "false", StringComparison.OrdinalIgnoreCase);
            }
        }

        /// <summary>
        /// Pragu i rreshtave (appSetting "KlientetServerModePragu", default 5000): per lista me te vogla rruga e vjeter
        /// (DataTable ne Session) eshte me e shpejte, sepse server mode ka nje kosto fikse ne .NET per cdo kerkese.
        /// </summary>
        public static int Pragu
        {
            get
            {
                int p;
                return int.TryParse(ConfigurationManager.AppSettings["KlientetServerModePragu"], out p) && p >= 0 ? p : 5000;
            }
        }

        private static readonly ConcurrentDictionary<string, Tuple<int, DateTime>> numri =
            new ConcurrentDictionary<string, Tuple<int, DateTime>>();
        private static readonly TimeSpan JetegjatesiaNumrit = TimeSpan.FromMinutes(10);

        /// <summary>Numri i klienteve (ose furnitoreve) jo te fshire te ndermarrjes; ruhet 10 minuta per (lidhje, ndermarrje, lloj).</summary>
        private static int NumriKF(string cs, int idNdermarrje, bool klient)
        {
            var celesi = cs + "|" + idNdermarrje + "|" + (klient ? "1" : "0");
            Tuple<int, DateTime> v;
            if (numri.TryGetValue(celesi, out v) && DateTime.UtcNow - v.Item2 < JetegjatesiaNumrit)
                return v.Item1;
            int n;
            using (var con = new SqlConnection(cs))
            using (var cmd = new SqlCommand("SELECT COUNT(*) FROM dbo.T_KLIENTFURNITOR WHERE IDNDERMARJE = @n AND LLOJIKF = @l AND IDSTATUSDOK <> 2", con))
            {
                cmd.Parameters.AddWithValue("@n", idNdermarrje);
                cmd.Parameters.AddWithValue("@l", klient);
                con.Open();
                n = Convert.ToInt32(cmd.ExecuteScalar());
            }
            numri[celesi] = Tuple.Create(n, DateTime.UtcNow);
            return n;
        }

        /// <summary>
        /// A perdoret server mode per databazen aktive, ndermarrjen, llojin (klient/furnitor) dhe konfigurimin e grides:
        /// funksioni 33 ekziston, appSetting-u nuk e ndalon, lista ka te pakten Pragu rreshta dhe kolonat e dukshme
        /// te konfigurimit jane ne funksion.
        /// </summary>
        public static bool EshteIDisponueshem(int idKonfigurimi, int idNdermarrje, bool klient)
        {
            if (!LejohetNgaKonfigurimi) return false;
            string cs;
            try { cs = ArtikujServerMode.ConnectionStringAktiv(); }
            catch { return false; }
            if (!FunksioniEkziston(cs)) return false;
            try
            {
                if (NumriKF(cs, idNdermarrje, klient) < Pragu) return false;
                return KolonatEKonfigurimit(cs, idKonfigurimi).Where(k => k.Item2).All(k => kolonat.Contains(k.Item1));
            }
            catch
            {
                return false;
            }
        }

        /// <summary>A eshte emri nje veti (kolone) e KlientListaRresht.</summary>
        public static bool EshteVetiERreshtit(string emri) => !string.IsNullOrEmpty(emri) && kolonat.Contains(emri);

        private static readonly Regex KolonaNeFilter = new Regex(@"\[([^\[\]]+)\]", RegexOptions.Compiled);

        /// <summary>
        /// Kolonat qe procedura e vjeter do t'i kthente per kete konfigurim (si #GRIDFK_COLS): kodet e konfigurimit qe jane te
        /// dukshme, ose ne filtrin e grides, ose ne renditje, ose IdKlientFurnitor / DtModifikimi. Grida krijon automatikisht
        /// kolona per te gjitha vetite e KlientListaRresht (104); faqja heq ato jashte ketij grupi, qe grida, combo-t e kolonave
        /// dhe dritarja e zgjedhjes se kolonave te jene si me pare (dhe faqja te mos ngadalesohet nga kolonat e fshehura).
        /// </summary>
        public static HashSet<string> KolonatEGrides(int idKonfigurimi, string filterExpression, string sortColumn)
        {
            var neFilter = new HashSet<string>(StringComparer.OrdinalIgnoreCase);
            foreach (Match m in KolonaNeFilter.Matches(filterExpression ?? ""))
                neFilter.Add(m.Groups[1].Value.Trim());
            sortColumn = sortColumn ?? "";
            var grupi = new HashSet<string>(StringComparer.Ordinal) { "IdKlientFurnitor" };
            foreach (var k in KolonatEKonfigurimit(ArtikujServerMode.ConnectionStringAktiv(), idKonfigurimi))
            {
                if (!kolonat.Contains(k.Item1)) continue;
                if (k.Item2 || neFilter.Contains(k.Item1)
                    || string.Equals(k.Item1, "DtModifikimi", StringComparison.OrdinalIgnoreCase)
                    || sortColumn.IndexOf(k.Item1 + ";", StringComparison.OrdinalIgnoreCase) >= 0)
                    grupi.Add(k.Item1);
            }
            return grupi;
        }

        private static bool FunksioniEkziston(string cs)
        {
            Tuple<bool, DateTime> v;
            if (ekzistonFunksioni.TryGetValue(cs, out v) && DateTime.UtcNow - v.Item2 < JetegjatesiaKontrollit)
                return v.Item1;
            bool ekziston = false;
            try
            {
                using (var con = new SqlConnection(cs))
                using (var cmd = new SqlCommand("SELECT CASE WHEN OBJECT_ID(N'" + Funksioni + "', N'IF') IS NULL THEN 0 ELSE 1 END", con))
                {
                    con.Open();
                    ekziston = Convert.ToInt32(cmd.ExecuteScalar()) == 1;
                }
            }
            catch
            {
                ekziston = false;
            }
            ekzistonFunksioni[cs] = Tuple.Create(ekziston, DateTime.UtcNow);
            return ekziston;
        }

        /// <summary>Kodet e kolonave te grides ASPxGridView_KF per konfigurimin dhe a jane te dukshme (si #GRIDFK_COLS i procedures).</summary>
        private static List<Tuple<string, bool>> KolonatEKonfigurimit(string cs, int idKonfigurimi)
        {
            var lista = new List<Tuple<string, bool>>();
            using (var con = new SqlConnection(cs))
            using (var cmd = new SqlCommand(@"SELECT t.GRIDATRUPIKODI, MAX(CASE WHEN t.GRIDATRUPIVISIBLE = 1 THEN 1 ELSE 0 END)
FROM T_GRIDAKOKA kok INNER JOIN T_GRIDATRUPI t ON t.GRIDAKOKAID = kok.GRIDKOKAID
WHERE kok.GRIDKOMPID = 123 AND kok.GRIDKOKAEMRI = 'ASPxGridView_KF' AND kok.IDKONFIGURIM = @k AND t.GRIDATRUPIKODI IS NOT NULL
GROUP BY t.GRIDATRUPIKODI", con))
            {
                cmd.Parameters.AddWithValue("@k", idKonfigurimi);
                con.Open();
                using (var r = cmd.ExecuteReader())
                    while (r.Read())
                        lista.Add(Tuple.Create(r.GetString(0).Trim(), r.GetInt32(1) == 1));
            }
            return lista;
        }

        /// <summary>
        /// "Kolona;Ascending,Kolona2;Descending" (si hfState sortColumn) ne "Kolona ASC, Kolona2 DESC"; kolonat qe nuk
        /// ekzistojne lihen jashte. Bosh -> IdKlientFurnitor.
        /// </summary>
        public static string RenditjaDefault(string sortColumn)
        {
            var pjeset = new List<string>();
            foreach (var p in (sortColumn ?? "").Split(new[] { ',' }, StringSplitOptions.RemoveEmptyEntries))
            {
                var f = p.Split(new[] { ';', ' ' }, StringSplitOptions.RemoveEmptyEntries);
                if (f.Length == 0 || !kolonat.Contains(f[0])) continue;
                var desc = f.Length > 1 && f[1].StartsWith("Desc", StringComparison.OrdinalIgnoreCase);
                pjeset.Add(f[0] + (desc ? " DESC" : " ASC"));
            }
            return pjeset.Count == 0 ? "IdKlientFurnitor" : string.Join(", ", pjeset);
        }

        /// <summary>Burimi per griden; DataContext-i jeton deri ne fund te kerkeses (faqja e mbyll ne Unload).</summary>
        public static LinqServerModeSource KrijoBurimin(int idNdermarrje, int idPerdorues, string sortColumn, out KlientetListaDataContext konteksti)
        {
            konteksti = new KlientetListaDataContext(ArtikujServerMode.ConnectionStringAktiv());
            return new LinqServerModeSource
            {
                ElementType = typeof(KlientListaRresht),
                KeyExpression = "IdKlientFurnitor",
                DefaultSorting = RenditjaDefault(sortColumn),
                QueryableSource = konteksti.Lista(idNdermarrje, idPerdorues)
            };
        }
    }

    public class KlientetListaDataContext : DataContext
    {
        private static readonly MappingSource mapping = new AttributeMappingSource();

        public KlientetListaDataContext(string connectionString) : base(connectionString, mapping)
        {
            ObjectTrackingEnabled = false;
            CommandTimeout = 300;
        }

        [Function(Name = "dbo.fn_T_KLIENTFURNITOR_ListaServerMode", IsComposable = true)]
        public IQueryable<KlientListaRresht> Lista(
            [Parameter(Name = "IDNDERMARJE", DbType = "Decimal(18,0)")] decimal? idNdermarrje,
            [Parameter(Name = "IDPERDORUES", DbType = "Decimal(18,0)")] decimal? idPerdorues)
        {
            return CreateMethodCallQuery<KlientListaRresht>(this, (MethodInfo)MethodBase.GetCurrentMethod(), idNdermarrje, idPerdorues);
        }
    }
}
