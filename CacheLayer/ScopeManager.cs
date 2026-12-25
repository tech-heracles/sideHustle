using System;
using System.Collections.Generic;
using System.Web;

namespace CacheLayer
{
    public static class ScopeManager
    {
        public const string LoginNdermarrjePath = "Login_Ndermarrje.aspx";
        public const string ScopeIdKey = "scopeID";
        public const string IdNdermKey = "idNderm";
        public const string IdNdermVitKey = "idVitNdermarrje";
        public const string NewScopeIdKey = "newScopeId";
        public static void RedirectToLoginNdermarrje(this HttpContext context)
        {
            if (context == null) throw new ArgumentNullException("context eshte null");
            if(context.Request.Url.ToString().Contains("confirmEmail")) context.Response.Redirect(LoginNdermarrjePath+ "?confirmEmail=true");
            else context.Response.Redirect(LoginNdermarrjePath);
        }
        public static string GjeneroScopeId()
        {
            return Guid.NewGuid().ToString();
        }

        // Lista eshte nje per gjithe sajtin dhe List<> nuk e duron shkrimin nga disa kerkesa njeheresh: dy hyrje ne te njejten
        // kohe e prishnin dhe me pas askush nuk hynte dot ("Index was outside the bounds of the array") deri ne rinisjen e sajtit.
        private static readonly object kyci = new object();

        public static bool IsScopeIdVlefshem(string scopeId)
        {
            if (string.IsNullOrWhiteSpace(scopeId)) return false;
            lock (kyci)
            {
                var lista = GlobalCacheManager.MyAppCache.Get<List<string>>(ScopeIdKey);
                return lista != null && lista.Contains(scopeId);
            }
        }
        public static void RuajScopeId(string scopeId)
        {
            lock (kyci)
            {
                var lista = GlobalCacheManager.MyAppCache.Get<List<string>>(ScopeIdKey) ?? new List<string>();
                lista.Add(scopeId);
                GlobalCacheManager.MyAppCache.Set(ScopeIdKey, lista);
            }
        }

        public static void HiqScopeId(string scopeId)
        {
            if (string.IsNullOrWhiteSpace(scopeId))
                return;
            lock (kyci)
            {
                var lista = GlobalCacheManager.MyAppCache?.Get<List<string>>(ScopeIdKey);
                if (lista != null && lista.Remove(scopeId))
                    GlobalCacheManager.MyAppCache.Set(ScopeIdKey, lista);
            }
        }
    }
}
