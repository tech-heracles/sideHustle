using System;
using System.Configuration;
using System.Collections.Concurrent;
using System.Data;
using System.Data.Linq;
using System.Data.Linq.Mapping;
using System.Data.SqlClient;
using System.Linq;
using System.Reflection;
using AlphaWeb.Core.Interfaces.Data;
using AlphaWeb.Infrastructure.Data.AdoNet;
using DbCore.IMBUtils.DataBase;
using DevExpress.Data.Linq;

namespace PlatinumWeb.Helpers
{
    /// <summary>
    /// Lista e artikujve (Shto_Artikull.aspx) ne "server mode": grida pyet SQL Server-in vetem per faqen qe shihet
    /// (numerimi, filtrat, renditja, grupimi, kerkimi behen ne SQL), ne vend qe te lexoje te gjithe artikujt ne nje
    /// DataTable ne Session. Burimi eshte funksioni dbo.fn_T_ARTIKULLI_ListaServerMode (optimizim 32), qe kthen te njejtat
    /// kolona si prc_T_ARTIKULLI_merrArtikullSipasNdermarjesAndAutorizimDT per rastin default (pa Kosto/Gjendje/Cmime).
    /// Perdoret vetem kur funksioni ekziston ne databazen aktive dhe appSetting "ArtikujServerMode" nuk eshte "false";
    /// perndryshe faqja ndjek rrugen e vjeter.
    /// </summary>
    public static class ArtikujServerMode
    {
        private static readonly ConcurrentDictionary<string, Tuple<bool, DateTime>> ekzistonFunksioni =
            new ConcurrentDictionary<string, Tuple<bool, DateTime>>();
        private static readonly TimeSpan JetegjatesiaKontrollit = TimeSpan.FromMinutes(5);

        public static bool LejohetNgaKonfigurimi
        {
            get
            {
                var v = ConfigurationManager.AppSettings["ArtikujServerMode"];
                return !string.Equals(v, "false", StringComparison.OrdinalIgnoreCase);
            }
        }

        public static string ConnectionStringAktiv()
        {
            return new DbManager(DataProviderType.SqlServer, MyConnectionsManager.GetSelectedConNameServer()).ConnectionString;
        }

        /// <summary>A mund te perdoret server mode per databazen aktive (konfigurimi + funksioni 32 ekziston).</summary>
        public static bool EshteIDisponueshem()
        {
            if (!LejohetNgaKonfigurimi) return false;
            string cs;
            try { cs = ConnectionStringAktiv(); }
            catch { return false; }
            Tuple<bool, DateTime> v;
            if (ekzistonFunksioni.TryGetValue(cs, out v) && DateTime.UtcNow - v.Item2 < JetegjatesiaKontrollit)
                return v.Item1;
            bool ekziston = false;
            try
            {
                using (var con = new SqlConnection(cs))
                using (var cmd = new SqlCommand("SELECT CASE WHEN OBJECT_ID(N'dbo.fn_T_ARTIKULLI_ListaServerMode', N'IF') IS NULL THEN 0 ELSE 1 END", con))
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

        /// <summary>
        /// Krijon burimin per griden. DataContext-i duhet te jetoje deri ne fund te kerkeses (grida pyet gjate render-it);
        /// faqja e mbyll ne Unload.
        /// </summary>
        public static LinqServerModeSource KrijoBurimin(int idNdermarrje, int idPerdorues, out ArtikujListaDataContext konteksti)
        {
            konteksti = new ArtikujListaDataContext(ConnectionStringAktiv());
            return new LinqServerModeSource
            {
                ElementType = typeof(ArtikullListaRresht),
                KeyExpression = "IdArtikulli",
                DefaultSorting = "IdArtikulli",
                QueryableSource = konteksti.Lista(idNdermarrje, idPerdorues)
            };
        }
    }

    public class ArtikujListaDataContext : DataContext
    {
        private static readonly MappingSource mapping = new AttributeMappingSource();

        public ArtikujListaDataContext(string connectionString) : base(connectionString, mapping)
        {
            ObjectTrackingEnabled = false;
            CommandTimeout = 300;
        }

        [Function(Name = "dbo.fn_T_ARTIKULLI_ListaServerMode", IsComposable = true)]
        public IQueryable<ArtikullListaRresht> Lista(
            [Parameter(Name = "IDNDERMARJE", DbType = "Decimal(18,0)")] decimal? idNdermarrje,
            [Parameter(Name = "IDPERDORUES", DbType = "Decimal(18,0)")] decimal? idPerdorues)
        {
            return CreateMethodCallQuery<ArtikullListaRresht>(this, (MethodInfo)MethodBase.GetCurrentMethod(), idNdermarrje, idPerdorues);
        }
    }

    /// <summary>Nje rresht i fn_T_ARTIKULLI_ListaServerMode (emrat dhe tipet si kolonat e DataTable-it te procedures).</summary>
    public class ArtikullListaRresht
    {
        [Column(Name = "IdArtikulli", DbType = "NUMERIC(18,0) NOT NULL", CanBeNull = false, IsPrimaryKey = true)]
        public decimal IdArtikulli { get; set; }

        [Column(Name = "Kodbari", DbType = "NVARCHAR(MAX) NOT NULL", CanBeNull = false)]
        public string Kodbari { get; set; }

        [Column(Name = "KodArtikulli", DbType = "VARCHAR(50) NOT NULL", CanBeNull = false)]
        public string KodArtikulli { get; set; }

        [Column(Name = "PershkrimArtikulli", DbType = "VARCHAR(1000)", CanBeNull = true)]
        public string PershkrimArtikulli { get; set; }

        [Column(Name = "PershkrimiAngArtikulli", DbType = "VARCHAR(MAX)", CanBeNull = true)]
        public string PershkrimiAngArtikulli { get; set; }

        [Column(Name = "KodiDoganorArtikulli", DbType = "VARCHAR(100) NOT NULL", CanBeNull = false)]
        public string KodiDoganorArtikulli { get; set; }

        [Column(Name = "VendodhjeArtikulli", DbType = "VARCHAR(100) NOT NULL", CanBeNull = false)]
        public string VendodhjeArtikulli { get; set; }

        [Column(Name = "Kodifikimi1Artikulli", DbType = "NUMERIC(18,0)", CanBeNull = true)]
        public decimal? Kodifikimi1Artikulli { get; set; }

        [Column(Name = "Kodifikimi2Artikulli", DbType = "NUMERIC(18,0)", CanBeNull = true)]
        public decimal? Kodifikimi2Artikulli { get; set; }

        [Column(Name = "OrigjineArtikulli", DbType = "VARCHAR(100) NOT NULL", CanBeNull = false)]
        public string OrigjineArtikulli { get; set; }

        [Column(Name = "Njesi1Artikulli", DbType = "NUMERIC(18,0)", CanBeNull = true)]
        public decimal? Njesi1Artikulli { get; set; }

        [Column(Name = "Njesi2Artikulli", DbType = "NUMERIC(18,0)", CanBeNull = true)]
        public decimal? Njesi2Artikulli { get; set; }

        [Column(Name = "KoeficientArtikulli", DbType = "FLOAT", CanBeNull = true)]
        public double? KoeficientArtikulli { get; set; }

        [Column(Name = "IdFurnitoriKryesor", DbType = "NUMERIC(18,0)", CanBeNull = true)]
        public decimal? IdFurnitoriKryesor { get; set; }

        [Column(Name = "PeshaBrutoArtikulli", DbType = "DECIMAL(18,2) NOT NULL", CanBeNull = false)]
        public decimal PeshaBrutoArtikulli { get; set; }

        [Column(Name = "PeshaNetoArtikulli", DbType = "DECIMAL(18,2) NOT NULL", CanBeNull = false)]
        public decimal PeshaNetoArtikulli { get; set; }

        [Column(Name = "DetajimArtikulli", DbType = "BIT NOT NULL", CanBeNull = false)]
        public bool DetajimArtikulli { get; set; }

        [Column(Name = "Klasa", DbType = "NUMERIC(18,0) NOT NULL", CanBeNull = false)]
        public decimal Klasa { get; set; }

        [Column(Name = "IdSkemaKontabilitetiArtikulli", DbType = "NUMERIC(18,0)", CanBeNull = true)]
        public decimal? IdSkemaKontabilitetiArtikulli { get; set; }

        [Column(Name = "IdLlogariInventari", DbType = "NUMERIC(18,0)", CanBeNull = true)]
        public decimal? IdLlogariInventari { get; set; }

        [Column(Name = "IdLlogariBlerje", DbType = "NUMERIC(18,0)", CanBeNull = true)]
        public decimal? IdLlogariBlerje { get; set; }

        [Column(Name = "IdLlogariShitje", DbType = "NUMERIC(18,0)", CanBeNull = true)]
        public decimal? IdLlogariShitje { get; set; }

        [Column(Name = "IdLlogariTeTrete", DbType = "NUMERIC(18,0)", CanBeNull = true)]
        public decimal? IdLlogariTeTrete { get; set; }

        [Column(Name = "IdLlogariShpenzime", DbType = "NUMERIC(18,0)", CanBeNull = true)]
        public decimal? IdLlogariShpenzime { get; set; }

        [Column(Name = "IdLlogariAmortizimi", DbType = "NUMERIC(18,0)", CanBeNull = true)]
        public decimal? IdLlogariAmortizimi { get; set; }

        [Column(Name = "IdLlogariPakesimi", DbType = "NUMERIC(18,0)", CanBeNull = true)]
        public decimal? IdLlogariPakesimi { get; set; }

        [Column(Name = "MinimumArtikulli", DbType = "DECIMAL(18,2) NOT NULL", CanBeNull = false)]
        public decimal MinimumArtikulli { get; set; }

        [Column(Name = "MaximumArtikulli", DbType = "DECIMAL(18,2) NOT NULL", CanBeNull = false)]
        public decimal MaximumArtikulli { get; set; }

        [Column(Name = "MetodeKostojeArtikulli", DbType = "NUMERIC(18,0)", CanBeNull = true)]
        public decimal? MetodeKostojeArtikulli { get; set; }

        [Column(Name = "LlogaritjaKMSHArtikulli", DbType = "INT NOT NULL", CanBeNull = false)]
        public int LlogaritjaKMSHArtikulli { get; set; }

        [Column(Name = "ZevendesimAutomatikArtikulli", DbType = "INT NOT NULL", CanBeNull = false)]
        public int ZevendesimAutomatikArtikulli { get; set; }

        [Column(Name = "IdPerdoruesi", DbType = "NUMERIC(18,0) NOT NULL", CanBeNull = false)]
        public decimal IdPerdoruesi { get; set; }

        [Column(Name = "IdNdermarje", DbType = "NUMERIC(18,0)", CanBeNull = true)]
        public decimal? IdNdermarje { get; set; }

        [Column(Name = "KontrollGjendje", DbType = "BIT", CanBeNull = true)]
        public bool? KontrollGjendje { get; set; }

        [Column(Name = "KontrollCmimi", DbType = "BIT", CanBeNull = true)]
        public bool? KontrollCmimi { get; set; }

        [Column(Name = "KontrollGjendjeArtikulli", DbType = "BIT", CanBeNull = true)]
        public bool? KontrollGjendjeArtikulli { get; set; }

        [Column(Name = "IdTvsh", DbType = "NUMERIC(18,0)", CanBeNull = true)]
        public decimal? IdTvsh { get; set; }

        [Column(Name = "IdKonfig", DbType = "NUMERIC(18,0)", CanBeNull = true)]
        public decimal? IdKonfig { get; set; }

        [Column(Name = "Aktiv", DbType = "BIT", CanBeNull = true)]
        public bool? Aktiv { get; set; }

        [Column(Name = "IdStatusDok", DbType = "NUMERIC(18,0)", CanBeNull = true)]
        public decimal? IdStatusDok { get; set; }

        [Column(Name = "DtKrijimi", DbType = "DATETIME", CanBeNull = true)]
        public DateTime? DtKrijimi { get; set; }

        [Column(Name = "DtModifikimi", DbType = "DATETIME", CanBeNull = true)]
        public DateTime? DtModifikimi { get; set; }

        [Column(Name = "KodKodifikimi1", DbType = "VARCHAR(50)", CanBeNull = true)]
        public string KodKodifikimi1 { get; set; }

        [Column(Name = "KodKodifikimi2", DbType = "VARCHAR(50)", CanBeNull = true)]
        public string KodKodifikimi2 { get; set; }

        [Column(Name = "KodNjesia1", DbType = "VARCHAR(50)", CanBeNull = true)]
        public string KodNjesia1 { get; set; }

        [Column(Name = "KodNjesia2", DbType = "VARCHAR(50)", CanBeNull = true)]
        public string KodNjesia2 { get; set; }

        [Column(Name = "PershkrimNjesia1", DbType = "VARCHAR(100)", CanBeNull = true)]
        public string PershkrimNjesia1 { get; set; }

        [Column(Name = "PershkrimNjesia2", DbType = "VARCHAR(100)", CanBeNull = true)]
        public string PershkrimNjesia2 { get; set; }

        [Column(Name = "KodFurnitori", DbType = "VARCHAR(100)", CanBeNull = true)]
        public string KodFurnitori { get; set; }

        [Column(Name = "EmertimFurnitori", DbType = "VARCHAR(100)", CanBeNull = true)]
        public string EmertimFurnitori { get; set; }

        [Column(Name = "PershkrimKlasa", DbType = "VARCHAR(100)", CanBeNull = true)]
        public string PershkrimKlasa { get; set; }

        [Column(Name = "KodSkema", DbType = "VARCHAR(20)", CanBeNull = true)]
        public string KodSkema { get; set; }

        [Column(Name = "NrLlogBlerje", DbType = "VARCHAR(20)", CanBeNull = true)]
        public string NrLlogBlerje { get; set; }

        [Column(Name = "NrLlogInventari", DbType = "VARCHAR(20)", CanBeNull = true)]
        public string NrLlogInventari { get; set; }

        [Column(Name = "NrLlogShitje", DbType = "VARCHAR(20)", CanBeNull = true)]
        public string NrLlogShitje { get; set; }

        [Column(Name = "NrLlogShpenzime", DbType = "VARCHAR(20)", CanBeNull = true)]
        public string NrLlogShpenzime { get; set; }

        [Column(Name = "NrLlogTeTrete", DbType = "VARCHAR(20)", CanBeNull = true)]
        public string NrLlogTeTrete { get; set; }

        [Column(Name = "NrLlogAmortizimi", DbType = "VARCHAR(20)", CanBeNull = true)]
        public string NrLlogAmortizimi { get; set; }

        [Column(Name = "NrLlogPakesimi", DbType = "VARCHAR(20)", CanBeNull = true)]
        public string NrLlogPakesimi { get; set; }

        [Column(Name = "KodTaksa", DbType = "VARCHAR(20)", CanBeNull = true)]
        public string KodTaksa { get; set; }

        [Column(Name = "Autorizimet", DbType = "NVARCHAR(MAX)", CanBeNull = true)]
        public string Autorizimet { get; set; }

        [Column(Name = "LlojiArt", DbType = "BIT", CanBeNull = true)]
        public bool? LlojiArt { get; set; }

        [Column(Name = "SasiNjesi", DbType = "DECIMAL(18,2)", CanBeNull = true)]
        public decimal? SasiNjesi { get; set; }

        [Column(Name = "Scrap", DbType = "DECIMAL(18,2)", CanBeNull = true)]
        public decimal? Scrap { get; set; }

        [Column(Name = "ProdhimMePorosi", DbType = "BIT", CanBeNull = true)]
        public bool? ProdhimMePorosi { get; set; }

        [Column(Name = "IdKategoriDetajimi", DbType = "NUMERIC(18,0)", CanBeNull = true)]
        public decimal? IdKategoriDetajimi { get; set; }

        [Column(Name = "IdKategoriDetajimi2", DbType = "NUMERIC(18,0)", CanBeNull = true)]
        public decimal? IdKategoriDetajimi2 { get; set; }

        [Column(Name = "KontrollGjendjeDetajim2", DbType = "BIT", CanBeNull = true)]
        public bool? KontrollGjendjeDetajim2 { get; set; }

        [Column(Name = "Objektiva", DbType = "VARCHAR(20)", CanBeNull = true)]
        public string Objektiva { get; set; }

        [Column(Name = "IdObjektivaKosto", DbType = "NUMERIC(18,0)", CanBeNull = true)]
        public decimal? IdObjektivaKosto { get; set; }

        [Column(Name = "PershkrimKodifikimi1", DbType = "VARCHAR(100)", CanBeNull = true)]
        public string PershkrimKodifikimi1 { get; set; }

        [Column(Name = "PershkrimKodifikimi2", DbType = "VARCHAR(100)", CanBeNull = true)]
        public string PershkrimKodifikimi2 { get; set; }

        [Column(Name = "IdLlojGarancia", DbType = "NUMERIC(18,0)", CanBeNull = true)]
        public decimal? IdLlojGarancia { get; set; }

        [Column(Name = "Garancia", DbType = "DECIMAL(18,2)", CanBeNull = true)]
        public decimal? Garancia { get; set; }

        [Column(Name = "IdMagazina", DbType = "NUMERIC(18,0)", CanBeNull = true)]
        public decimal? IdMagazina { get; set; }

        [Column(Name = "Magazina", DbType = "VARCHAR(20)", CanBeNull = true)]
        public string Magazina { get; set; }

        [Column(Name = "IRezervueshem", DbType = "BIT", CanBeNull = true)]
        public bool? IRezervueshem { get; set; }

        [Column(Name = "PerTransferim", DbType = "BIT", CanBeNull = true)]
        public bool? PerTransferim { get; set; }

        [Column(Name = "Loan", DbType = "BIT", CanBeNull = true)]
        public bool? Loan { get; set; }

        [Column(Name = "Dhurate", DbType = "BIT", CanBeNull = true)]
        public bool? Dhurate { get; set; }

        [Column(Name = "AplikimDhurate", DbType = "TINYINT", CanBeNull = true)]
        public byte? AplikimDhurate { get; set; }

        [Column(Name = "Pike", DbType = "DECIMAL(18,2)", CanBeNull = true)]
        public decimal? Pike { get; set; }

        [Column(Name = "Vlere", DbType = "DECIMAL(18,2)", CanBeNull = true)]
        public decimal? Vlere { get; set; }

        [Column(Name = "KodVFOne", DbType = "VARCHAR(20)", CanBeNull = true)]
        public string KodVFOne { get; set; }

        [Column(Name = "MeSerial", DbType = "BIT", CanBeNull = true)]
        public bool? MeSerial { get; set; }

        [Column(Name = "IShitshem", DbType = "BIT", CanBeNull = true)]
        public bool? IShitshem { get; set; }

        [Column(Name = "MbetjeShitshme", DbType = "BIT", CanBeNull = true)]
        public bool? MbetjeShitshme { get; set; }

        [Column(Name = "IdArtRaportuesi", DbType = "NUMERIC(18,0)", CanBeNull = true)]
        public decimal? IdArtRaportuesi { get; set; }

        [Column(Name = "ArtRaportues", DbType = "VARCHAR(50)", CanBeNull = true)]
        public string ArtRaportues { get; set; }

        [Column(Name = "PerPeshore", DbType = "BIT", CanBeNull = true)]
        public bool? PerPeshore { get; set; }

        [Column(Name = "PershkrimTeFurnitori", DbType = "VARCHAR(100)", CanBeNull = true)]
        public string PershkrimTeFurnitori { get; set; }

        [Column(Name = "SiperfaqjaM2", DbType = "VARCHAR(500)", CanBeNull = true)]
        public string SiperfaqjaM2 { get; set; }

        [Column(Name = "NrKontrate", DbType = "VARCHAR(500)", CanBeNull = true)]
        public string NrKontrate { get; set; }

        [Column(Name = "NrPasurie", DbType = "VARCHAR(500)", CanBeNull = true)]
        public string NrPasurie { get; set; }

        [Column(Name = "ZonaKadastrale", DbType = "VARCHAR(500)", CanBeNull = true)]
        public string ZonaKadastrale { get; set; }

        [Column(Name = "Shasia", DbType = "VARCHAR(500)", CanBeNull = true)]
        public string Shasia { get; set; }

        [Column(Name = "Marka", DbType = "VARCHAR(500)", CanBeNull = true)]
        public string Marka { get; set; }

        [Column(Name = "Modeli", DbType = "VARCHAR(500)", CanBeNull = true)]
        public string Modeli { get; set; }

        [Column(Name = "VitProdhimi", DbType = "VARCHAR(500)", CanBeNull = true)]
        public string VitProdhimi { get; set; }

        [Column(Name = "TeDhenaTeknike", DbType = "VARCHAR(500)", CanBeNull = true)]
        public string TeDhenaTeknike { get; set; }

        [Column(Name = "MeBarkodLogjik", DbType = "BIT", CanBeNull = true)]
        public bool? MeBarkodLogjik { get; set; }

        [Column(Name = "SkemaBarkodit", DbType = "VARCHAR(100)", CanBeNull = true)]
        public string SkemaBarkodit { get; set; }

        [Column(Name = "Kodifikimi3Artikulli", DbType = "NUMERIC(18,0)", CanBeNull = true)]
        public decimal? Kodifikimi3Artikulli { get; set; }

        [Column(Name = "KodKodifikimi3", DbType = "VARCHAR(50)", CanBeNull = true)]
        public string KodKodifikimi3 { get; set; }

        [Column(Name = "PershkrimKodifikimi3", DbType = "VARCHAR(100)", CanBeNull = true)]
        public string PershkrimKodifikimi3 { get; set; }

        [Column(Name = "Njesia", DbType = "NVARCHAR(MAX)", CanBeNull = true)]
        public string Njesia { get; set; }

        [Column(Name = "Detajim1", DbType = "NVARCHAR(MAX)", CanBeNull = true)]
        public string Detajim1 { get; set; }

        [Column(Name = "Detajim2", DbType = "NVARCHAR(MAX)", CanBeNull = true)]
        public string Detajim2 { get; set; }

        [Column(Name = "AparatBazaar", DbType = "BIT", CanBeNull = true)]
        public bool? AparatBazaar { get; set; }

        [Column(Name = "KodOferte", DbType = "VARCHAR(20)", CanBeNull = true)]
        public string KodOferte { get; set; }

        [Column(Name = "ArtikullIVjeter", DbType = "BIT", CanBeNull = true)]
        public bool? ArtikullIVjeter { get; set; }

        [Column(Name = "IdKategoriSeriali", DbType = "NUMERIC(18,0)", CanBeNull = true)]
        public decimal? IdKategoriSeriali { get; set; }

        [Column(Name = "Gjendje", DbType = "FLOAT", CanBeNull = true)]
        public double? Gjendje { get; set; }

        [Column(Name = "Kosto", DbType = "INT", CanBeNull = true)]
        public int? Kosto { get; set; }

        [Column(Name = "IdLlogariRezerve", DbType = "NUMERIC(18,0)", CanBeNull = true)]
        public decimal? IdLlogariRezerve { get; set; }

        [Column(Name = "NrLlogRez", DbType = "VARCHAR(20)", CanBeNull = true)]
        public string NrLlogRez { get; set; }

        [Column(Name = "IdLlogariPakesimRezerve", DbType = "NUMERIC(18,0)", CanBeNull = true)]
        public decimal? IdLlogariPakesimRezerve { get; set; }

        [Column(Name = "NrLlogPakRez", DbType = "VARCHAR(20)", CanBeNull = true)]
        public string NrLlogPakRez { get; set; }

        [Column(Name = "MeRezerveRivleresimi", DbType = "BIT", CanBeNull = true)]
        public bool? MeRezerveRivleresimi { get; set; }

        [Column(Name = "KaraktereTAC", DbType = "INT", CanBeNull = true)]
        public int? KaraktereTAC { get; set; }

        [Column(Name = "LLOGARITKOMISION", DbType = "BIT", CanBeNull = true)]
        public bool? LLOGARITKOMISION { get; set; }

        [Column(Name = "LlogariKomisioni", DbType = "INT", CanBeNull = true)]
        public int? LlogariKomisioni { get; set; }

        [Column(Name = "NrLlogariKomisioni", DbType = "VARCHAR(20)", CanBeNull = true)]
        public string NrLlogariKomisioni { get; set; }

        [Column(Name = "StokuMaxVfOne", DbType = "INT", CanBeNull = true)]
        public int? StokuMaxVfOne { get; set; }

        [Column(Name = "KodiIBarit", DbType = "VARCHAR(50)", CanBeNull = true)]
        public string KodiIBarit { get; set; }

        [Column(Name = "IRimbursueshem", DbType = "BIT", CanBeNull = true)]
        public bool? IRimbursueshem { get; set; }
    }
}
