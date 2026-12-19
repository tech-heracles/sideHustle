using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Net;
using System.Text;
using System.Web;

namespace AvecDesktop.Host
{
    /// <summary>
    /// Nje kerkese HTTP e HttpListener-it e pershtatur per HttpRuntime (si ato te IIS/Cassini).
    /// Pergjigja mbahet ne memorie deri ne flush-in e fundit, qe te dergohet me Content-Length (keep-alive pa chunked);
    /// Response.Flush() i ndermjetem e dergon menjehere (chunked).
    /// </summary>
    internal sealed class KerkeseWeb : HttpWorkerRequest
    {
        private static readonly string[] DokumentetDefault = { "Default.aspx", "FaqeKryesore.aspx" };
        private static readonly string[] ZgjatimetMePathInfo = { ".aspx", ".asmx", ".ashx", ".axd", ".svc", ".asax", ".ascx" };

        private readonly HttpListenerContext konteksti;
        private readonly HttpListenerRequest kerkesa;
        private readonly HttpListenerResponse pergjigja;
        private readonly string rrugaFizike;
        private readonly int porta;

        private readonly string rawUrl;
        private string rrugaUri;     // e dekoduar, p.sh. /Faqe.aspx/Metoda
        private string skedari;      // /Faqe.aspx
        private string pathInfo;     // /Metoda
        private readonly string queryString;

        private readonly MemoryStream trupi = new MemoryStream();
        private bool kokatDerguar;
        private bool perfundoi;
        private long contentLengthNgaKoka = -1;
        private readonly Stream hyrja;

        public KerkeseWeb(HttpListenerContext konteksti, string rrugaFizike, int porta)
        {
            this.konteksti = konteksti;
            kerkesa = konteksti.Request;
            pergjigja = konteksti.Response;
            this.rrugaFizike = rrugaFizike;
            this.porta = porta;
            rawUrl = kerkesa.RawUrl ?? "/";
            int q = rawUrl.IndexOf('?');
            string rrugaRaw = q >= 0 ? rawUrl.Substring(0, q) : rawUrl;
            queryString = q >= 0 ? rawUrl.Substring(q + 1) : string.Empty;
            rrugaUri = Uri.UnescapeDataString(rrugaRaw);
            if (rrugaUri.Length == 0 || rrugaUri[0] != '/')
                rrugaUri = "/" + rrugaUri;
            hyrja = kerkesa.HasEntityBody ? kerkesa.InputStream : null;
            NdajPathInfo();
        }

        private void NdajPathInfo()
        {
            skedari = rrugaUri;
            pathInfo = string.Empty;
            // /Faqe.aspx/Metoda (PageMethods), /Sherbim.asmx/Metoda
            int fillimi = 1;
            while (fillimi < rrugaUri.Length)
            {
                int pjerreta = rrugaUri.IndexOf('/', fillimi);
                if (pjerreta < 0)
                    break;
                string segmenti = rrugaUri.Substring(fillimi, pjerreta - fillimi);
                string zgjatimi = Path.GetExtension(segmenti);
                if (Array.Exists(ZgjatimetMePathInfo, z => string.Equals(z, zgjatimi, StringComparison.OrdinalIgnoreCase)))
                {
                    skedari = rrugaUri.Substring(0, pjerreta);
                    pathInfo = rrugaUri.Substring(pjerreta);
                    return;
                }
                fillimi = pjerreta + 1;
            }
        }

        /// <summary>
        /// Si defaultDocument i IIS: "/" -> /Default.aspx. Dosje pa "/" ne fund -> 301 me "/".
        /// Kthen false kur pergjigja u dha ketu.
        /// </summary>
        public bool ZgjidhDokumentinDefault()
        {
            if (pathInfo.Length != 0)
                return true;
            string fizik = MapPath(skedari);
            if (fizik == null || !Directory.Exists(fizik))
                return true;
            if (!skedari.EndsWith("/", StringComparison.Ordinal))
            {
                pergjigja.StatusCode = 301;
                string query = queryString.Length > 0 ? "?" + queryString : string.Empty;
                pergjigja.RedirectLocation = skedari + "/" + query;
                pergjigja.ContentLength64 = 0;
                pergjigja.Close();
                return false;
            }
            foreach (string d in DokumentetDefault)
            {
                if (File.Exists(Path.Combine(fizik, d)))
                {
                    skedari = skedari + d;
                    return true;
                }
            }
            return true;
        }

        // ---------------- kerkesa ----------------

        public override string GetUriPath() => skedari + pathInfo;
        public override string GetQueryString() => queryString;
        public override byte[] GetQueryStringRawBytes() => queryString.Length == 0 ? null : Encoding.ASCII.GetBytes(queryString);
        public override string GetRawUrl() => rawUrl;
        public override string GetHttpVerbName() => kerkesa.HttpMethod;
        public override string GetHttpVersion() => "HTTP/" + kerkesa.ProtocolVersion.ToString(2);
        public override string GetProtocol() => "HTTP";
        public override bool IsSecure() => false;
        public override string GetRemoteAddress() => kerkesa.RemoteEndPoint?.Address.ToString() ?? "127.0.0.1";
        public override int GetRemotePort() => kerkesa.RemoteEndPoint?.Port ?? 0;
        public override string GetRemoteName() => GetRemoteAddress();
        public override string GetLocalAddress() => kerkesa.LocalEndPoint?.Address.ToString() ?? "127.0.0.1";
        public override int GetLocalPort() => porta;
        public override string GetServerName() => "localhost";
        public override string GetAppPath() => "/";
        public override string GetAppPathTranslated() => rrugaFizike;
        public override string GetFilePath() => skedari;
        public override string GetFilePathTranslated() => MapPath(skedari);
        public override string GetPathInfo() => pathInfo;
        public override IntPtr GetUserToken() => IntPtr.Zero;

        public override string MapPath(string virtualPath)
        {
            if (string.IsNullOrEmpty(virtualPath) || virtualPath == "/")
                return rrugaFizike;
            string relative = virtualPath.TrimStart('/').Replace('/', '\\');
            return Path.Combine(rrugaFizike, relative);
        }

        public override string GetKnownRequestHeader(int index)
        {
            return kerkesa.Headers[GetKnownRequestHeaderName(index)];
        }

        public override string GetUnknownRequestHeader(string name) => kerkesa.Headers[name];

        public override string[][] GetUnknownRequestHeaders()
        {
            var lista = new List<string[]>();
            var kokat = kerkesa.Headers;
            for (int i = 0; i < kokat.Count; i++)
            {
                string emri = kokat.GetKey(i);
                if (GetKnownRequestHeaderIndex(emri) < 0)
                    lista.Add(new[] { emri, kokat.Get(i) });
            }
            return lista.ToArray();
        }

        public override string GetServerVariable(string name)
        {
            switch (name)
            {
                case "HTTPS": return "off";
                case "SERVER_SOFTWARE": return "AVEC-Desktop/1.0";
                case "SERVER_PROTOCOL": return GetHttpVersion();
                case "LOGON_USER":
                case "AUTH_USER":
                case "REMOTE_USER":
                case "AUTH_TYPE":
                case "AUTH_PASSWORD": return string.Empty;
                case "APPL_MD_PATH": return "/LM/W3SVC/1/ROOT";
                case "APPL_PHYSICAL_PATH": return rrugaFizike;
                case "INSTANCE_ID": return "1";
                case "HTTP_HOST": return kerkesa.Headers["Host"];
                default: return null;
            }
        }

        public override byte[] GetPreloadedEntityBody() => null;
        public override int GetPreloadedEntityBodyLength() => 0;
        public override bool IsEntireEntityBodyIsPreloaded() => hyrja == null;

        public override int ReadEntityBody(byte[] buffer, int size) => ReadEntityBody(buffer, 0, size);

        public override int ReadEntityBody(byte[] buffer, int offset, int size)
        {
            if (hyrja == null)
                return 0;
            try { return hyrja.Read(buffer, offset, size); }
            catch { return 0; }
        }

        public override bool IsClientConnected() => !perfundoi;

        // ---------------- pergjigja ----------------

        public override void SendStatus(int statusCode, string statusDescription)
        {
            if (kokatDerguar)
                return;
            pergjigja.StatusCode = statusCode;
            if (!string.IsNullOrEmpty(statusDescription))
                pergjigja.StatusDescription = statusDescription;
        }

        public override void SendKnownResponseHeader(int index, string value)
        {
            if (kokatDerguar)
                return;
            switch (index)
            {
                case HeaderContentLength:
                    long.TryParse(value, NumberStyles.Integer, CultureInfo.InvariantCulture, out contentLengthNgaKoka);
                    return;
                case HeaderTransferEncoding:
                case HeaderKeepAlive:
                case HeaderConnection:
                case HeaderDate:
                case HeaderServer:
                    return;
                case HeaderContentType:
                    pergjigja.ContentType = TipiPerSkedarin(value);
                    return;
                case HeaderLocation:
                    pergjigja.RedirectLocation = value;
                    return;
                default:
                    ShtoKoke(GetKnownResponseHeaderName(index), value);
                    return;
            }
        }

        /// <summary>
        /// StaticFileHandler i ASP.NET (classic) nuk njeh disa tipe qe ne IIS vijne nga staticContent/mimeMap
        /// (p.sh. .svg del application/octet-stream dhe shfletuesi nuk e shfaq si imazh).
        /// </summary>
        private string TipiPerSkedarin(string tipi)
        {
            if (tipi == null || !tipi.StartsWith("application/octet-stream", StringComparison.OrdinalIgnoreCase))
                return tipi;
            switch (Path.GetExtension(GetUriPath() ?? string.Empty).ToLowerInvariant())
            {
                case ".svg": return "image/svg+xml";
                case ".woff": return "font/woff";
                case ".woff2": return "font/woff2";
                case ".ttf": return "font/ttf";
                case ".otf": return "font/otf";
                case ".eot": return "application/vnd.ms-fontobject";
                case ".json": return "application/json";
                case ".gpx": return "text/xml";
                case ".webmanifest": return "application/manifest+json";
                case ".webp": return "image/webp";
                case ".mp4": return "video/mp4";
                default: return tipi;
            }
        }

        public override void SendUnknownResponseHeader(string name, string value)
        {
            if (kokatDerguar)
                return;
            ShtoKoke(name, value);
        }

        private void ShtoKoke(string emri, string vlera)
        {
            try
            {
                // Set-Cookie: Headers.Add qe secili cookie te shkoje ne koke te vecante (AddHeader e zevendeson)
                if (string.Equals(emri, "Set-Cookie", StringComparison.OrdinalIgnoreCase))
                    pergjigja.Headers.Add(emri, vlera);
                else
                    pergjigja.AddHeader(emri, vlera);
            }
            catch
            {
                // koke e ndaluar nga HttpListener (p.sh. WWW-Authenticate): nuk ka rendesi per AVEC
            }
        }

        public override void SendCalculatedContentLength(int contentLength) => contentLengthNgaKoka = contentLength;
        public override void SendCalculatedContentLength(long contentLength) => contentLengthNgaKoka = contentLength;
        public override bool HeadersSent() => kokatDerguar;

        public override void SendResponseFromMemory(byte[] data, int length)
        {
            if (length > 0)
                trupi.Write(data, 0, length);
        }

        public override void SendResponseFromMemory(IntPtr data, int length)
        {
            if (length <= 0)
                return;
            var b = new byte[length];
            System.Runtime.InteropServices.Marshal.Copy(data, b, 0, length);
            trupi.Write(b, 0, length);
        }

        public override void SendResponseFromFile(string filename, long offset, long length)
        {
            if (length == 0)
                return;
            using (var fs = new FileStream(filename, FileMode.Open, FileAccess.Read, FileShare.ReadWrite | FileShare.Delete))
                KopjoNgaSkedari(fs, offset, length);
        }

        public override void SendResponseFromFile(IntPtr handle, long offset, long length)
        {
            if (length == 0)
                return;
            using (var fs = new FileStream(new Microsoft.Win32.SafeHandles.SafeFileHandle(handle, false), FileAccess.Read))
                KopjoNgaSkedari(fs, offset, length);
        }

        private void KopjoNgaSkedari(FileStream fs, long offset, long length)
        {
            if (length < 0)
                length = fs.Length - offset;
            fs.Seek(offset, SeekOrigin.Begin);
            var b = new byte[Math.Min(length, 81920)];
            while (length > 0)
            {
                int n = fs.Read(b, 0, (int)Math.Min(b.Length, length));
                if (n <= 0)
                    break;
                trupi.Write(b, 0, n);
                length -= n;
                if (trupi.Length > 4 * 1024 * 1024)
                    Dergo(false);
            }
        }

        public override void FlushResponse(bool finalFlush)
        {
            Dergo(finalFlush);
        }

        private void Dergo(bool iFundit)
        {
            if (perfundoi)
                return;
            try
            {
                if (!kokatDerguar)
                {
                    kokatDerguar = true;
                    bool head = string.Equals(kerkesa.HttpMethod, "HEAD", StringComparison.OrdinalIgnoreCase);
                    if (iFundit)
                        pergjigja.ContentLength64 = head && contentLengthNgaKoka >= 0 ? contentLengthNgaKoka : trupi.Length;
                    else
                        pergjigja.SendChunked = true;
                }
                if (trupi.Length > 0)
                {
                    pergjigja.OutputStream.Write(trupi.GetBuffer(), 0, (int)trupi.Length);
                    trupi.SetLength(0);
                }
            }
            catch
            {
                perfundoi = true;
                try { pergjigja.Abort(); } catch { }
            }
        }

        public override void EndOfRequest()
        {
            if (!perfundoi)
            {
                Dergo(true);
                perfundoi = true;
                try { pergjigja.Close(); } catch { }
            }
            trupi.Dispose();
        }

        public override void CloseConnection()
        {
            try { pergjigja.KeepAlive = false; } catch { }
        }
    }
}
