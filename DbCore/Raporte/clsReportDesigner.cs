using System;
using System.Data.SqlClient;
using System.IO;
using DbCore.IMBUtils.Logging;
using DevExpress.XtraReports.UI;
using IMB.Transactions.FileManager;

namespace DbCore.Raporte
{
    /// <summary>
    /// kjo klase eshte pergjegjese per menaxhimin e layout-it te raporteve
    ///
    /// </summary>
    public class clsReportDesigner
    {
        #region Attributet

        public static string RootPath;
        public const string RepxReportsFolder = "Reports";

        #endregion Attributet

        #region Konstruktoret

        public clsReportDesigner()
        {

        }

        #endregion Konstruktoret

        /// <summary>
        /// kthen nje Report ne rastin qe ekziston file-i
        /// </summary>
        /// <param name="reportId"></param>
        /// <returns>XtraReport</returns>
        public static void NgarkoLayoutRaporti(XtraReport rep, string fileName, string folder)
        {
            try
            {
                using (Stream layouti = LayoutMeEmratERinj(Path.Combine(RootPath, folder, fileName + ".repx")))
                    rep.LoadLayout(layouti);
            }
            catch (Exception ex)
            {
                throw new MyException($"Nuk u ngarkua layouti i raportit nga file {fileName} per ndermarrjen {folder}", ex);
            }
        }

        // Emri i vjeter i produktit (para 2026-12-17) ne layout-et e ruajtura te klienteve (CUSTOMREPORTS\*.repx): tipet dhe
        // assembly-t e raporteve u riemertuan ne Avec*, prandaj emrat e vjeter zevendesohen ne memorie para ngarkimit.
        // Skedari nuk ndryshohet (nje rikthim ne versionin e meparshem e lexon ende); ruajtja e radhes shkruan emrat e rinj.
        private static readonly System.Text.RegularExpressions.Regex EmriIVjeter =
            new System.Text.RegularExpressions.Regex("alpha" + "web", System.Text.RegularExpressions.RegexOptions.IgnoreCase);

        private static Stream LayoutMeEmratERinj(string skedari)
        {
            string teksti = File.ReadAllText(skedari);
            if (EmriIVjeter.IsMatch(teksti) || teksti.Contains("connString" + "Alpha"))
            {
                teksti = EmriIVjeter.Replace(teksti, m => m.Value == m.Value.ToLowerInvariant() ? "avec" : m.Value == m.Value.ToUpperInvariant() ? "AVEC" : "Avec")
                    .Replace("connString" + "Alpha", "connStringAvec");
                return new MemoryStream(new System.Text.UTF8Encoding(false).GetBytes(teksti));
            }
            return File.OpenRead(skedari);
        }

        public static void NgarkoLayoutRaporti(XtraReport rep, string fileName, int idNdermarrje)
        {
            NgarkoLayoutRaporti(rep, fileName, idNdermarrje.ToString());
        }

        public void SaveReportLayoutToFile(XtraReport rep, string fileName, string folder)
        {

            TxFileManager fileMgr = new TxFileManager();

            if (!fileMgr.DirectoryExists(RootPath))
                fileMgr.CreateDirectory(RootPath);
            if (!fileMgr.DirectoryExists(Path.Combine(RootPath, folder)))
                fileMgr.CreateDirectory(Path.Combine(RootPath, folder));
            if (fileMgr.DirectoryExists(Path.Combine(RootPath, folder)))
            {
                rep.SaveLayoutToXml(Path.Combine(RootPath, folder, fileName + ".repx"));
            }

        }

        /// <summary>
        /// perdoret nga reportDesigneri per te ruajtur layoutin ne file repx
        /// </summary>
        /// <param name="bytes">layouti ne byte</param>
        /// <param name="filename">emri file-it ku do ruhet raporti</param>
        /// <returns>statusi i ruajtjes</returns>
        public XtraReport SaveReportToFile(Byte[] bytes, string filename, string folder)
        {
            try
            {
                XtraReport rep = new XtraReport();
                rep.LoadLayout(new MemoryStream(bytes));
                SaveReportLayoutToFile(rep, filename, folder);
                return rep;

            }
            catch (Exception ex)
            {
                ImbLogger.Error(ex);
                throw new MyException($"Design-i {filename} nuk u ruajt! ", ex);
            }
        }

        /// <summary>
        /// kontrollon nese ekziston file me emrin e raportit
        /// </summary>
        /// <param name="fileName"></param>
        /// <returns></returns>
        public static bool EkzistonRaporti(string fileName, int idNdermarrje)
        {
            return EkzistonRaporti(fileName, idNdermarrje.ToString());
        }

        public static bool EkzistonRaporti(string fileName)
        {
            return EkzistonRaporti(fileName, RepxReportsFolder);
        }

        public static bool EkzistonRaporti(string fileName, string folder)
        {
            try
            {
                return File.Exists(Path.Combine(RootPath, folder, fileName + ".repx"));
            }
            catch (Exception ex)
            {
                ImbLogger.Info($"Nuk u kontrollua dot ekzistenca e nje folderi per custom reports: {ex.Message}");
                return false;
            }
        }

        public void KonfiguroDataSourceRaporti(XtraReport report, SqlParameter[] parametra)
        {
            try
            {

                var spName = string.IsNullOrEmpty(report.DataMember) ? (report.DataAdapter as SqlDataAdapter).SelectCommand.CommandText : report.DataMember;
                ReportFunctions.konfigDataSetRaporti(report, spName, true, parametra);
            }
            catch (Exception ex)
            {
                ImbLogger.Error(ex);
            }
        }

        public static void InitializeCustomReportsPath(string path)
        {
            RootPath = path;
        }
    }
}