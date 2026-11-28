using System;
using System.Collections.Concurrent;
using System.Collections.Generic;
using System.Configuration;
using System.Data.Linq;
using System.Data.Linq.Mapping;
using System.Data.SqlClient;
using System.Linq;
using System.Reflection;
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

        /// <summary>A mund te perdoret server mode per databazen aktive dhe konfigurimin e grides.</summary>
        public static bool EshteIDisponueshem(int idKonfigurimi)
        {
            if (!LejohetNgaKonfigurimi) return false;
            string cs;
            try { cs = ArtikujServerMode.ConnectionStringAktiv(); }
            catch { return false; }
            if (!FunksioniEkziston(cs)) return false;
            try
            {
                return KolonatEKonfigurimit(cs, idKonfigurimi).All(k => kolonat.Contains(k));
            }
            catch
            {
                return false;
            }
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

        /// <summary>Kolonat e dukshme te grides ASPxGridView_KF per konfigurimin (si #GRIDFK_COLS i procedures).</summary>
        private static List<string> KolonatEKonfigurimit(string cs, int idKonfigurimi)
        {
            var lista = new List<string>();
            using (var con = new SqlConnection(cs))
            using (var cmd = new SqlCommand(@"SELECT DISTINCT t.GRIDATRUPIKODI
FROM T_GRIDAKOKA kok INNER JOIN T_GRIDATRUPI t ON t.GRIDAKOKAID = kok.GRIDKOKAID
WHERE kok.GRIDKOMPID = 123 AND kok.GRIDKOKAEMRI = 'ASPxGridView_KF' AND kok.IDKONFIGURIM = @k AND t.GRIDATRUPIVISIBLE = 1", con))
            {
                cmd.Parameters.AddWithValue("@k", idKonfigurimi);
                con.Open();
                using (var r = cmd.ExecuteReader())
                    while (r.Read())
                        if (!r.IsDBNull(0)) lista.Add(r.GetString(0).Trim());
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
