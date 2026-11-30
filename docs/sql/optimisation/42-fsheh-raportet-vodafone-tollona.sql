-- 42 - Fsheh nga menuja dhe lista e raporteve (RAPVISIBLE = 0) raportet e mbetura nga klientet e vjeter telekom
-- (Vodafone, VFONE, Tollona, M-Pesa, Post paid, Dealer, Bazaar, Bill payments, Guarantee, User Krediti) dhe dy raportet
-- qe lexojne nga databazat e jashtme IStation/webinf te nje klienti tjeter. Keto ose nuk kane layout ("Ky raport nuk
-- eshte ndertuar") ose deshtojne gjithmone ne nje instalim te ri.
-- Nuk fshihet asgje: shenohen vetem raportet qe ishin te dukshme, ne dbo.T_OPTIMIZIM_42, dhe 42-rollback i ben
-- perseri te dukshme. Raportet identifikohen nga procedura (SPEMRI), qe eshte e njejte ne cdo databaze.
-- I sigurt per t'u ekzekutuar disa here.
SET NOCOUNT ON;
SET XACT_ABORT ON;
GO
IF OBJECT_ID(N'dbo.T_OPTIMIZIM_42', N'U') IS NULL
    CREATE TABLE dbo.T_OPTIMIZIM_42 (IDRAPORTI int NOT NULL PRIMARY KEY);
GO
DECLARE @procedurat TABLE (SPEMRI nvarchar(200) PRIMARY KEY);
INSERT INTO @procedurat VALUES
    (N'PRC_RAP_POROSI_VODAFONE'), (N'PRC_RAP_BILL_PAYMENTS_PER_DAY'), (N'PRC_RAP_DAILY_GUARANTEE_PAYMENT'),
    (N'PRC_RAP_LISTA_ARKETIMEVE_ANULLIMEVE_postpaid'), (N'PRC_RAP_ARKA_PAGESADEALER'), (N'PRC_RAP_PagesatEKryeraPerMPesa'),
    (N'PRC_RAP_PagesatPerMPesaSipasIntervaleve'), (N'PRC_RAP_POST_PAID_PAYMENTS'), (N'PRC_RAP_UserKrediti'),
    (N'PRC_RAP_PERMBLEDHESESIPASKLIENTEVE_PAJISJEVE'), (N'PRC_RAP_ANALITIKSIPASKARTAVE'),
    (N'PRC_RAP_LIBERSHITJE_VODAFONE'), (N'PRC_RAP_MARZHISHITJES_TOLLONA'), (N'PRC_RAP_SHITJE_VFONE'),
    (N'PRC_RAP_POROSI_BAZAAR_DISCOUNTED_DEVICES'), (N'PRC_RAP_TOLLONA_ANALITIK'), (N'PRC_RAP_TOLLONA_PERMBLEDHES'),
    (N'PRC_RAP_STATUSI_POROSIVE_VFONE'), (N'PRC_RAP_APARATETeBLERAngaDEALER'), (N'PRC_RAP_GJENDJEARTIKUJ_VODAFONE_EXP'),
    (N'PRC_RAP_GJENDJEARTIKUJ_VODAFONE'), (N'PRC_RAP_MAGAZINAHYRJEVODAFONENdemarjeBije'),
    (N'PRC_RAP_VEPRIMETEANULLUARAVODAFONENdermarjeBije'), (N'PRC_RAP_VEPRIMETEANULLUARAVODAFONE');

BEGIN TRAN;
INSERT INTO dbo.T_OPTIMIZIM_42 (IDRAPORTI)
SELECT r.IDRAPORTI
FROM dbo.T_RAPORTI r JOIN dbo.T_SP s ON s.IDSP = r.IDSP JOIN @procedurat p ON p.SPEMRI = s.SPEMRI
WHERE r.RAPVISIBLE = 1 AND NOT EXISTS (SELECT 1 FROM dbo.T_OPTIMIZIM_42 o WHERE o.IDRAPORTI = r.IDRAPORTI);

UPDATE r SET RAPVISIBLE = 0
FROM dbo.T_RAPORTI r JOIN dbo.T_OPTIMIZIM_42 o ON o.IDRAPORTI = r.IDRAPORTI
WHERE r.RAPVISIBLE = 1;
PRINT CONCAT('42: raporte te fshehura: ', @@ROWCOUNT);
COMMIT;
GO
