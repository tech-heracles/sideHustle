using System;
using System.Collections.Generic;
using System.Diagnostics;
using System.Linq;
using AutoMapper;
using CacheLayer;

namespace DbCore.IMBUtils.Cache
{
    public static class CacheDataProvider
    {
        // Kerkesat e te njejtit perdorues vijne edhe njeheresh (faqja + WebAPI) dhe List<> nuk e duron shkrimin nga disa
        // threade: lista prishej dhe cdo faqe jepte "Index was outside the bounds of the array" deri ne daljen e perdoruesit.
        // Prandaj lista ne cache nuk ndryshohet kurre: shtimi ruan nje kopje te re, leximi nuk ka nevoje per kyc.
        private static readonly object kyci = new object();

        /// <summary>
        /// funksion generic i cili kerkon nje objekt te nje tipi te caktuar ne cache ne baze te session key,nese e gjen 
        /// mapon objektin e gjetur ne objektin thirres,ne rast te kundert mbush objektin qe e thirri nga db duke thirrur funksionin,
        /// qe merr si parameter per te mbushur objektin e kerkuar. 
        /// </summary>
        /// <typeparam name="T">tipi</typeparam>
        /// <param name="predicate">funksioni sipas te cilit do te behet kerkimi ne listen qe ndodhet ne session</param>
        /// <param name="funksioniMbushesNgaDb">funksioni i cili do thirret nese objekti i kerkuar sipas filtrit te dhene nuk gjendet</param>
        /// <param name="objektiDest">objekti ne te cilin do kopjohet objekti i gjetur sipas filtrit</param>
        /// <param name="saveNewCopyToCache">ne rastet kur referenca perdoret per objekte te ndryshme,
        /// eshte e nevojshme per te ruajtur nje kopje te objektit te gjetur ne session,per te mos referuar tek i njejti objekt</param>
        /// <returns>objekti i kerkuar</returns>
        public static T FillObjectFromCache<T>(this ICache appCache, Func<T, bool> predicate, Func<T> funksioniMbushesNgaDb, T objektiDest,string customKey="", bool saveNewCopyToCache = false)
        {
            var sessionKey =$"{typeof(T).FullName}_{customKey}";
            //kerkojme ne session nese gjejme ndonje list me element te ketij tpi
            var ngaCache = appCache.Get<List<T>>(sessionKey);
            var objektiKerkuar = ngaCache == null ? default(T) : ngaCache.FirstOrDefault(predicate);
            if (objektiKerkuar == null)
            {
                Debug.WriteLine($"objekt  FROM DB");
                objektiKerkuar = funksioniMbushesNgaDb.Invoke();

                var perCache = saveNewCopyToCache ? Mapper.Map<T, T>(objektiKerkuar) : objektiKerkuar;
                lock (kyci)
                {
                    var listaERe = new List<T>(appCache.Get<List<T>>(sessionKey) ?? new List<T>()) { perCache };
                    appCache.Set(sessionKey, listaERe, false);
                }
                return objektiKerkuar;
            }
            Mapper.Map(objektiKerkuar, objektiDest);
            Debug.WriteLine($"objekt  FROM SESSION");
            return objektiKerkuar;
        }
        /// <summary>
        /// heq nga session cache objektet me celsat e kaluar si param 
        /// </summary>
        /// <param name="keys"></param>
        public static void ClearSessionCache(params string[] keys)
        {

            var cache = GlobalCacheManager.MySessionCache;
            var keysToRemove = new List<string>();
            foreach (var key in cache.AllKeys)
            {
                if (ContainsAnyIgnoreCase(key,keys)) keysToRemove.Add(key);
            }
            keysToRemove.ForEach(key =>
            {
                cache.Remove(key, false);
            });
        }

        public static bool ContainsAnyIgnoreCase(string stringu, params string[] vlera)
        {
            return !string.IsNullOrEmpty(stringu) && vlera.Any(item => stringu.IndexOf(item, StringComparison.InvariantCultureIgnoreCase) > -1);
        }
    }
}
