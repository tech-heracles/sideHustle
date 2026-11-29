using System;
using System.Data.Linq.Mapping;

namespace PlatinumWeb.Helpers
{
    /// <summary>Nje rresht i dbo.fn_T_KLIENTFURNITOR_ListaServerMode (gjeneruar me tools\servermode\gjenero-klase.sql).</summary>
    public class KlientListaRresht
    {
        [Column(Name = "IdKlientFurnitor", DbType = "NUMERIC(18,0) NOT NULL", CanBeNull = false, IsPrimaryKey = true)]
        public decimal IdKlientFurnitor { get; set; }

        [Column(Name = "KodKlientFurnitor", DbType = "VARCHAR(100)")]
        public string KodKlientFurnitor { get; set; }

        [Column(Name = "NrLlogKlientFurnitor", DbType = "VARCHAR(20)")]
        public string NrLlogKlientFurnitor { get; set; }

        [Column(Name = "IdLlogari", DbType = "NUMERIC(18,0)")]
        public decimal? IdLlogari { get; set; }

        [Column(Name = "LlojiKF", DbType = "BIT NOT NULL", CanBeNull = false)]
        public bool LlojiKF { get; set; }

        [Column(Name = "TitulliKF", DbType = "INT NOT NULL", CanBeNull = false)]
        public int TitulliKF { get; set; }

        [Column(Name = "AktivitetiKF", DbType = "VARCHAR(100) NOT NULL", CanBeNull = false)]
        public string AktivitetiKF { get; set; }

        [Column(Name = "EmertimiKF", DbType = "VARCHAR(100) NOT NULL", CanBeNull = false)]
        public string EmertimiKF { get; set; }

        [Column(Name = "EmerKerkimiKF", DbType = "VARCHAR(100)")]
        public string EmerKerkimiKF { get; set; }

        [Column(Name = "NiptiKF", DbType = "VARCHAR(20) NOT NULL", CanBeNull = false)]
        public string NiptiKF { get; set; }

        [Column(Name = "QytetiKF", DbType = "NUMERIC(18,0)")]
        public decimal? QytetiKF { get; set; }

        [Column(Name = "ShtetiKF", DbType = "VARCHAR(20)")]
        public string ShtetiKF { get; set; }

        [Column(Name = "TelKF", DbType = "VARCHAR(200)")]
        public string TelKF { get; set; }

        [Column(Name = "FaxKF", DbType = "VARCHAR(20)")]
        public string FaxKF { get; set; }

        [Column(Name = "CelKF", DbType = "VARCHAR(20)")]
        public string CelKF { get; set; }

        [Column(Name = "EmailKF", DbType = "VARCHAR(500)")]
        public string EmailKF { get; set; }

        [Column(Name = "WebPageKF", DbType = "VARCHAR(50)")]
        public string WebPageKF { get; set; }

        [Column(Name = "IBANKF", DbType = "VARCHAR(50)")]
        public string IBANKF { get; set; }

        [Column(Name = "LlogariBankareKF", DbType = "VARCHAR(20)")]
        public string LlogariBankareKF { get; set; }

        [Column(Name = "AktivKF", DbType = "BIT NOT NULL", CanBeNull = false)]
        public bool AktivKF { get; set; }

        [Column(Name = "IdLlogZbritje", DbType = "NUMERIC(18,0)")]
        public decimal? IdLlogZbritje { get; set; }

        [Column(Name = "IdLlogariDytesore", DbType = "NUMERIC(18,0)")]
        public decimal? IdLlogariDytesore { get; set; }

        [Column(Name = "IdKushtePagese", DbType = "NUMERIC(18,0)")]
        public decimal? IdKushtePagese { get; set; }

        [Column(Name = "IdMetoda", DbType = "NUMERIC(18,0)")]
        public decimal? IdMetoda { get; set; }

        [Column(Name = "MaturimiKF", DbType = "NUMERIC(18,0)")]
        public decimal? MaturimiKF { get; set; }

        [Column(Name = "IdKatZbritje", DbType = "NUMERIC(18,0)")]
        public decimal? IdKatZbritje { get; set; }

        [Column(Name = "LimitParalajmerues", DbType = "INT")]
        public int? LimitParalajmerues { get; set; }

        [Column(Name = "LimitBllokues", DbType = "INT")]
        public int? LimitBllokues { get; set; }

        [Column(Name = "IdKategoriKlienti", DbType = "NUMERIC(18,0)")]
        public decimal? IdKategoriKlienti { get; set; }

        [Column(Name = "KushteDergimi", DbType = "VARCHAR(20)")]
        public string KushteDergimi { get; set; }

        [Column(Name = "MenyraTransportit", DbType = "VARCHAR(20)")]
        public string MenyraTransportit { get; set; }

        [Column(Name = "OfertaAutomatike", DbType = "BIT")]
        public bool? OfertaAutomatike { get; set; }

        [Column(Name = "VleraLimitPorositur", DbType = "DECIMAL(18,2)")]
        public decimal? VleraLimitPorositur { get; set; }

        [Column(Name = "Prioriteti", DbType = "INT")]
        public int? Prioriteti { get; set; }

        [Column(Name = "CmimUlet", DbType = "DECIMAL(18,2)")]
        public decimal? CmimUlet { get; set; }

        [Column(Name = "IdNivelCmimi", DbType = "NUMERIC(18,0)")]
        public decimal? IdNivelCmimi { get; set; }

        [Column(Name = "IdPerfaqesuesShitje", DbType = "NUMERIC(18,0)")]
        public decimal? IdPerfaqesuesShitje { get; set; }

        [Column(Name = "IdQenderKosto", DbType = "NUMERIC(18,0)")]
        public decimal? IdQenderKosto { get; set; }

        [Column(Name = "IdFushata", DbType = "NUMERIC(18,0)")]
        public decimal? IdFushata { get; set; }

        [Column(Name = "ZbritjeAnalitike", DbType = "NUMERIC(18,0)")]
        public decimal? ZbritjeAnalitike { get; set; }

        [Column(Name = "ZbritjeTotal", DbType = "DECIMAL(18,2)")]
        public decimal? ZbritjeTotal { get; set; }

        [Column(Name = "IdNdermarja", DbType = "NUMERIC(18,0)")]
        public decimal? IdNdermarja { get; set; }

        [Column(Name = "Viti", DbType = "NUMERIC(18,0)")]
        public decimal? Viti { get; set; }

        [Column(Name = "IdPerdoruesi", DbType = "NUMERIC(18,0) NOT NULL", CanBeNull = false)]
        public decimal IdPerdoruesi { get; set; }

        [Column(Name = "IdKonfig", DbType = "NUMERIC(18,0)")]
        public decimal? IdKonfig { get; set; }

        [Column(Name = "NrLlogZbritje", DbType = "VARCHAR(20)")]
        public string NrLlogZbritje { get; set; }

        [Column(Name = "KodKatZbritje", DbType = "VARCHAR(50)")]
        public string KodKatZbritje { get; set; }

        [Column(Name = "PerqindjeKatZbritje", DbType = "DECIMAL(18,2)")]
        public decimal? PerqindjeKatZbritje { get; set; }

        [Column(Name = "PershkrimNivelCmimi", DbType = "VARCHAR(100)")]
        public string PershkrimNivelCmimi { get; set; }

        [Column(Name = "KodKushtePagese", DbType = "VARCHAR(20)")]
        public string KodKushtePagese { get; set; }

        [Column(Name = "KodPerfaqesuesShitje", DbType = "VARCHAR(20)")]
        public string KodPerfaqesuesShitje { get; set; }

        [Column(Name = "PershkrimNivelZbritje", DbType = "VARCHAR(100)")]
        public string PershkrimNivelZbritje { get; set; }

        [Column(Name = "EmriQytetitKF", DbType = "VARCHAR(100)")]
        public string EmriQytetitKF { get; set; }

        [Column(Name = "Monedha", DbType = "VARCHAR(20)")]
        public string Monedha { get; set; }

        [Column(Name = "DtAzhornimi", DbType = "VARCHAR(10) NOT NULL", CanBeNull = false)]
        public string DtAzhornimi { get; set; }

        [Column(Name = "DtLidhje", DbType = "VARCHAR(10) NOT NULL", CanBeNull = false)]
        public string DtLidhje { get; set; }

        [Column(Name = "MonedhaZbritje", DbType = "VARCHAR(20)")]
        public string MonedhaZbritje { get; set; }

        [Column(Name = "IdStatusDok", DbType = "NUMERIC(18,0)")]
        public decimal? IdStatusDok { get; set; }

        [Column(Name = "DtKrijimi", DbType = "DATETIME")]
        public DateTime? DtKrijimi { get; set; }

        [Column(Name = "DtModifikimi", DbType = "DATETIME")]
        public DateTime? DtModifikimi { get; set; }

        [Column(Name = "Licenca", DbType = "VARCHAR(100)")]
        public string Licenca { get; set; }

        [Column(Name = "Swift", DbType = "VARCHAR(100)")]
        public string Swift { get; set; }

        [Column(Name = "EmriBanka", DbType = "NUMERIC(18,0)")]
        public decimal? EmriBanka { get; set; }

        [Column(Name = "AdresaBanka", DbType = "VARCHAR(100)")]
        public string AdresaBanka { get; set; }

        [Column(Name = "Grupim1KF", DbType = "VARCHAR(50)")]
        public string Grupim1KF { get; set; }

        [Column(Name = "Grupim2KF", DbType = "VARCHAR(50)")]
        public string Grupim2KF { get; set; }

        [Column(Name = "Grupim3KF", DbType = "VARCHAR(50)")]
        public string Grupim3KF { get; set; }

        [Column(Name = "NrTVSH", DbType = "VARCHAR(20)")]
        public string NrTVSH { get; set; }

        [Column(Name = "Objektiva", DbType = "VARCHAR(20)")]
        public string Objektiva { get; set; }

        [Column(Name = "IdObjektivaKosto", DbType = "NUMERIC(18,0)")]
        public decimal? IdObjektivaKosto { get; set; }

        [Column(Name = "IdKrijuesi", DbType = "NUMERIC(18,0)")]
        public decimal? IdKrijuesi { get; set; }

        [Column(Name = "Krijuesi", DbType = "VARCHAR(20)")]
        public string Krijuesi { get; set; }

        [Column(Name = "IdNdermarjeBij", DbType = "NUMERIC(18,0)")]
        public decimal? IdNdermarjeBij { get; set; }

        [Column(Name = "NdermarjeBij", DbType = "VARCHAR(20)")]
        public string NdermarjeBij { get; set; }

        [Column(Name = "LlojPorosie", DbType = "TINYINT")]
        public byte? LlojPorosie { get; set; }

        [Column(Name = "Kupon", DbType = "BIT")]
        public bool? Kupon { get; set; }

        [Column(Name = "AdresaKlientFurnitor", DbType = "VARCHAR(100)")]
        public string AdresaKlientFurnitor { get; set; }

        [Column(Name = "KodiPostar", DbType = "VARCHAR(100)")]
        public string KodiPostar { get; set; }

        [Column(Name = "NrLlogDytesor", DbType = "VARCHAR(20)")]
        public string NrLlogDytesor { get; set; }

        [Column(Name = "Koordinata", DbType = "NVARCHAR(MAX)")]
        public string Koordinata { get; set; }

        [Column(Name = "IdPerfaqesuesShitje2", DbType = "NUMERIC(18,0)")]
        public decimal? IdPerfaqesuesShitje2 { get; set; }

        [Column(Name = "KodPerfaqesuesShitje2", DbType = "VARCHAR(20)")]
        public string KodPerfaqesuesShitje2 { get; set; }

        [Column(Name = "KlientSpecifik", DbType = "BIT")]
        public bool? KlientSpecifik { get; set; }

        [Column(Name = "Fermer", DbType = "BIT")]
        public bool? Fermer { get; set; }

        [Column(Name = "AutoNgarkese", DbType = "BIT")]
        public bool? AutoNgarkese { get; set; }

        [Column(Name = "ShitjePaTvsh", DbType = "BIT")]
        public bool? ShitjePaTvsh { get; set; }

        [Column(Name = "PerqindjeAgjenti", DbType = "DECIMAL(18,3)")]
        public decimal? PerqindjeAgjenti { get; set; }

        [Column(Name = "PerqindjeAgjenti2", DbType = "DECIMAL(18,3)")]
        public decimal? PerqindjeAgjenti2 { get; set; }

        [Column(Name = "PershkrimGrupim2KF", DbType = "VARCHAR(100)")]
        public string PershkrimGrupim2KF { get; set; }

        [Column(Name = "Prospekt", DbType = "BIT")]
        public bool? Prospekt { get; set; }

        [Column(Name = "EmailPerPajisje", DbType = "VARCHAR(100)")]
        public string EmailPerPajisje { get; set; }

        [Column(Name = "IdKlientFurnitorKryesor", DbType = "NUMERIC(18,0)")]
        public decimal? IdKlientFurnitorKryesor { get; set; }

        [Column(Name = "Shenime", DbType = "VARCHAR(500)")]
        public string Shenime { get; set; }

        [Column(Name = "DteDatelindjaKF", DbType = "DATETIME")]
        public DateTime? DteDatelindjaKF { get; set; }

        [Column(Name = "IdPerfaqesuesShitje3", DbType = "NUMERIC(18,0)")]
        public decimal? IdPerfaqesuesShitje3 { get; set; }

        [Column(Name = "KodPerfaqesuesShitje3", DbType = "VARCHAR(20)")]
        public string KodPerfaqesuesShitje3 { get; set; }

        [Column(Name = "PerqindjeAgjenti3", DbType = "DECIMAL(18,3)")]
        public decimal? PerqindjeAgjenti3 { get; set; }

        [Column(Name = "IDTVSH", DbType = "NUMERIC(18,0)")]
        public decimal? IDTVSH { get; set; }

        [Column(Name = "EMERTIMFATURE", DbType = "VARCHAR(100)")]
        public string EMERTIMFATURE { get; set; }

        [Column(Name = "LLOGARITKOMISION", DbType = "BIT")]
        public bool? LLOGARITKOMISION { get; set; }

        [Column(Name = "KodIntegrimi", DbType = "VARCHAR(100)")]
        public string KodIntegrimi { get; set; }

        [Column(Name = "KodiISKSH", DbType = "VARCHAR(100)")]
        public string KodiISKSH { get; set; }

        [Column(Name = "MeDogane", DbType = "BIT")]
        public bool? MeDogane { get; set; }

        [Column(Name = "TipiId", DbType = "VARCHAR(100)")]
        public string TipiId { get; set; }
    }
}

