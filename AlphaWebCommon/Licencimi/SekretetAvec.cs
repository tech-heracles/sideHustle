using System;
using System.Security.Cryptography;
using System.Text;
using System.Web.Configuration;

namespace DbCore.IMBUtils.Licencimi
{
    /// <summary>
    /// Lexon sekretet e serverit nga appSettings (avecLicense.config): AvecInstallationKey, AvecDbMasterKeyPassword.
    /// Vlera mund te jete e enkriptuar me DPAPI te makines ("dpapi:" + base64, nga tools\enkripto-sekretet.ps1),
    /// qe nje kopje e skedarit (backup, zip, email) te mos e nxjerre celesin; vlera e thjeshte pranohet ende.
    /// </summary>
    public static class SekretetAvec
    {
        public const string Prefiksi = "dpapi:";
        private static readonly byte[] Entropia = Encoding.UTF8.GetBytes("AVEC.Sekretet.v1");

        public static string Lexo(string celesi)
        {
            string vlera = WebConfigurationManager.AppSettings[celesi];
            if (string.IsNullOrEmpty(vlera) || !vlera.StartsWith(Prefiksi, StringComparison.Ordinal))
                return vlera;
            byte[] te_dhenat = ProtectedData.Unprotect(Convert.FromBase64String(vlera.Substring(Prefiksi.Length)), Entropia, DataProtectionScope.LocalMachine);
            return Encoding.UTF8.GetString(te_dhenat);
        }
    }
}
