/*
  DRAFT 46 (2026-12-25): rregullat e konvertimit te dokumenteve (T_NIVELREGJKONVERTO) te ndermarrjet e reja.
  prc_T_NIVELREGJISTRIMI_shtoDokumentatDefault i kopjonte brenda ciklit te niveleve: kur niveli i synuar nuk ishte krijuar
  ende, rregulli ruhej me IDNIVELKONVERT NULL (8 nga 14: urdher shitje -> fature, kerkese -> oferte ...) dhe programi thoshte
  "Dokumentet nuk mund te konvertohen!".
    1. procedura i shton rregullat pasi jane krijuar te gjitha nivelet
    2. ndermarrjet ekzistuese: vetem te nivelet qe kane rreshta NULL shtohen rregullat e M_DEFAULT (-1) qe mungojne, dhe
       rreshtat NULL hiqen. Rregullat e tjera nuk preken. Nese mungojne me shume rregulla se sa rreshta NULL ka niveli,
       perdoruesi i ka ndryshuar vete: niveli nuk preket.
  Gjendja e meparshme: hequr.T_OBJEKTE_46, hequr.T_KONVERTIMET_46. Ekzekutimi i dyte nuk ndryshon asgje.
    - kthimi mbrapsht: 46-rollback-rregullat-e-konvertimit.sql
  Run: avec-db-upgrade.ps1 (manifest draft-46) ose sqlcmd -S localhost\HERACLES -d DRAFT -E -C -b -f 65001 -i 46-rregullat-e-konvertimit.sql
*/
SET XACT_ABORT ON;
SET NOCOUNT ON;
SET QUOTED_IDENTIFIER ON;

IF SCHEMA_ID('hequr') IS NULL EXEC('CREATE SCHEMA hequr');
IF OBJECT_ID('hequr.T_KONVERTIMET_46') IS NOT NULL
BEGIN
    PRINT 'Skripti 46 eshte ekzekutuar tashme ne kete databaze: asgje per te bere.';
    RETURN;
END

BEGIN TRAN;

SELECT CAST(o.name AS sysname) AS emri, m.definition AS perkufizimi
INTO hequr.T_OBJEKTE_46
FROM sys.sql_modules m JOIN sys.objects o ON o.object_id = m.object_id
WHERE o.object_id = OBJECT_ID('dbo.prc_T_NIVELREGJISTRIMI_shtoDokumentatDefault');

EXEC (N'ALTER PROCEDURE prc_T_NIVELREGJISTRIMI_shtoDokumentatDefault
(
	@IDNDERMARJE T_FOR_KEY,
	@IDNDERMNGA T_FOR_KEY
)
AS BEGIN
	set nocount on
	
declare @id t_for_key
declare @nivelet table (idvjeter int primary key, idri int)
DECLARE @Err Int
DECLARE kursornivelregjistrimi CURSOR FAST_FORWARD
FOR 
SELECT idnivel
FROM t_nivelregjistrimi
WHERE idndermarrje=@IDNDERMNGA and idkatdok>0 AND idstatusdok<>2

OPEN kursornivelregjistrimi  
FETCH NEXT FROM kursornivelregjistrimi INTO @id  

WHILE @@FETCH_STATUS = 0  
BEGIN 
	declare @idnivelri t_for_key
	declare @idkonfri t_for_key
	declare @idkonf t_for_key
	declare @grida t_for_key
	declare @gridare t_for_key 
	declare @idgridakoka t_for_key 
	declare @gridatrupiid t_for_key 
	declare @gridatrupiidEre t_for_key 
	declare @kushtiri t_for_key
	declare @kushti t_for_key
	
	insert T_NIVELREGJISTRIMI  
	select  IDKATDOK, KODI, PERSHKRIMI, RADHA, AKTIV, @IDNDERMARJE, IDPERDORUESI, IDSTATUSDOK, GETDATE(), null, NRSERIALUNIK
	from T_NIVELREGJISTRIMI	
	where IDNIVEL =@id
	
	set @idnivelri  =@@IDENTITY 
	insert into T_LIDHESPERKONTROLL  select @idnivelri ,idtabperkontroll from T_LIDHESPERKONTROLL  where IDNIVEL =@id
			
	declare kursorkonf cursor FAST_FORWARD
	for select IDKONFIGAMBJENTE  from T_KONFIGAMBJENTE  where IDNIVEL =@id --AND IDSTATUSDOK<>2//nestila u hoq sepse ka konfigurime te buxhetoreve qe rine te fshehura per ndermarjet por per buxhetoret duhen
	open kursorkonf
	fetch next from kursorkonf into @idkonf
	WHILE @@FETCH_STATUS = 0  
		BEGIN 
		

			insert T_KONFIGAMBJENTE (KODKONFIGAMBJENTE, PERSHKRIMKONFIGAMBJENTE_sq, IDKATDOK, RADHA, DEFAULTKONFIGAMBJENTE, IDNIVEL, IDSKEMKONT, IDNDERMARJE, IDKONFIGURIMI, IDSTATUSDOK, DTKRIJIMI, DTMODIFIKIMI, IDPERDORUESI, IDKONFIGFORMATNR, PERSHKRIMKONFIGAMBJENTE_en, LLOJI, PERSHKRIMKONFIGAMBJENTE_fr)
			select KODKONFIGAMBJENTE, PERSHKRIMKONFIGAMBJENTE_sq, IDKATDOK, Radha, DEFAULTKONFIGAMBJENTE, @idnivelri, IDSKEMKONT, @IDNDERMARJE, IDKONFIGURIMI,
				IDSTATUSDOK, GETDATE(), NULL, IDPERDORUESI,(SELECT IDFORMKONFIG from dbo.T_FORMATNRKONFIG tf WHERE tf.IDNDERMARJE=@IDNDERMARJE AND tf.IDSTATUSDOK=1 AND kodi=(SELECT kodi FROM dbo.T_FORMATNRKONFIG tf2 WHERE tf2.IDFORMKONFIG= T_KONFIGAMBJENTE.IDKONFIGFORMATNR)), PERSHKRIMKONFIGAMBJENTE_en, LLOJI,PERSHKRIMKONFIGAMBJENTE_fr
			from T_KONFIGAMBJENTE 
			where IDNIVEL =@id  and IDKONFIGAMBJENTE =@idkonf
			
			set @idkonfri =@@IDENTITY 
	
			insert T_ATRIBUTETRUPI (IDKONTROLL, IDKONFIGAMBJENTE, VLEREDEFAULT_sq, VISIBLE, ENABLED1, IDKONFIGLUPA, IDENTIFIKUES, RRESHTI, KOLONA, DETYRUESHME, IDNRAUTOMATIK, VLEREDEFAULT_en, UNIKE, VLEREDEFAULT_fr)
			select IDKONTROLL, @idkonfri , VLEREDEFAULT_sq, VISIBLE, ENABLED1, IDKONFIGLUPA, IDENTIFIKUES, RRESHTI, KOLONA, detyrueshme, (SELECT idnrautom FROM dbo.T_NRAUTOM tn WHERE tn.IDNDERMARJE=@IDNDERMARJE AND tn.IDSTATUSDOK=1 AND tn.KODINRAUTOM=(SELECT kodinrautom FROM dbo.T_NRAUTOM tn2 WHERE tn2.IDNRAUTOM=dbo.T_ATRIBUTETRUPI.IDNRAUTOMATIK)), VLEREDEFAULT_en,UNIKE, VLEREDEFAULT_fr
			from T_ATRIBUTETRUPI
			where IDKONFIGAMBJENTE =@idkonf  
			
			declare kursorkushti cursor FAST_FORWARD
			for 
			select IDKUSHTEMPLATE from t_kushtemplate where  IDKONFIGAMBJENTE =@idkonf
			open kursorkushti
			fetch next from kursorkushti into @kushti
			WHILE @@FETCH_STATUS = 0  
			BEGIN 	
			insert T_KUSHTEMPLATE select   @idkonfri , IDKUSHT, VLERA from T_KUSHTEMPLATE  where IDKUSHTEMPLATE=@kushti
			set @kushtiri=@@identity
			insert into T_KONFLLOJRRESHTI SELECT     @kushtiri, IDLLOJRRESHTI, rend
			FROM         T_KONFLLOJRRESHTI where IDKUSHTEMPLATE=@kushti
			fetch next from kursorkushti into @kushti
				END
			CLOSE kursorkushti  
			DEALLOCATE kursorkushti
			
			/*duhet bere me kursor edhe per griden, sepse ka konfigurime qe kane nga dy grida*/
			declare kursorGridaKoka cursor FAST_FORWARD
			for		
			select GRIDKOKAID  from T_GRIDAKOKA  where IDKONFIGURIM =@idkonf 
			
			OPEN kursorGridaKoka  
			FETCH NEXT FROM kursorGridaKoka INTO @idgridakoka  
			WHILE @@FETCH_STATUS = 0  
			BEGIN 			
				insert T_GRIDAKOKA 
					select	GRIDKOKAEMRI, GRIDKOMPID, @idkonfri, MENYREFILTRIMI, TOPROWS ,CustomCustomizationWindow
					from	T_GRIDAKOKA 
					where	GRIDKOKAID =@idgridakoka  
				set @gridare =@@IDENTITY 
				insert T_GRIDATRUPI (GRIDAKOKAID, GRIDATRUPIINDEX, GRIDATRUPIVISIBLE, GRIDATRUPIKODI, GRIDATRUPIPERSHKRIMI_sq, GRIDATRUPIREADONLY, GRIDATRUPIWIDTH, GRIDATRUPIINDEXORIGJINAL, IDKONFIGLUPA, VISIBLECOSTUMIZE, GRIDATRUPIPERSHKRIMI_en, TIPI, LLOJFORMATFUSHE, GRIDATRUPIPERSHKRIMI_fr)
					select	@gridare, GRIDATRUPIINDEX, GRIDATRUPIVISIBLE, GRIDATRUPIKODI, GRIDATRUPIPERSHKRIMI_sq, GRIDATRUPIREADONLY, GRIDATRUPIWIDTH, GRIDATRUPIINDEXORIGJINAL ,IDKONFIGLUPA, VISIBLECOSTUMIZE, GRIDATRUPIPERSHKRIMI_en, TIPI,LLOJFORMATFUSHE, GRIDATRUPIPERSHKRIMI_fr 
					from	T_GRIDATRUPI  
					where	GRIDAKOKAID = @idgridakoka 								
				
				declare kursorPerGridaTrupi cursor FAST_FORWARD
				for
				select GRIDATRUPIID from T_GRIDATRUPI gt where gt.GRIDAKOKAID =@idgridakoka
				and IDKONFIGLUPA = 1
				OPEN kursorPerGridaTrupi
				FETCH NEXT FROM kursorPerGridaTrupi INTO @gridatrupiid  
				
				WHILE @@FETCH_STATUS = 0  
				BEGIN
					select @gridatrupiidEre =gt.GRIDATRUPIID from T_GRIDATRUPI gt where gt.GRIDAKOKAID =@gridare  and gt.GRIDATRUPIKODI =
					(select gt2.GRIDATRUPIKODI from T_GRIDATRUPI gt2 where gt2.GRIDATRUPIID = @gridatrupiid)
					 
					insert into T_LUPAMULTIPLE
					select @gridatrupiidEre,lm.IDKONFIGAMBJENTELUPA,lm.IDKONFIGAMBJENTE from T_LUPAMULTIPLE lm
					where GRIDATRUPIID= @gridatrupiid
					
					FETCH NEXT FROM kursorPerGridaTrupi INTO @gridatrupiid  							
				END	
				
				CLOSE kursorPerGridaTrupi  
				DEALLOCATE kursorPerGridaTrupi								
				
				FETCH NEXT FROM kursorGridaKoka INTO @idgridakoka   
			END
			CLOSE kursorGridaKoka  
			DEALLOCATE kursorGridaKoka
			
			fetch next from kursorkonf into @idkonf
		end 
	CLOSE kursorkonf  
	DEALLOCATE kursorkonf
	
	-- rregullat e konvertimit shtohen pas ciklit, kur te gjitha nivelet e reja ekzistojne
	insert into @nivelet (idvjeter, idri) values (@id, @idnivelri)



	FETCH NEXT FROM kursornivelregjistrimi INTO @id  
	
END  

CLOSE kursornivelregjistrimi  
DEALLOCATE kursornivelregjistrimi

insert into T_NIVELREGJKONVERTO (IDNIVEL, IDNIVELKONVERT)
select n.idri, t.idri
from T_NIVELREGJKONVERTO k
join @nivelet n on n.idvjeter = k.IDNIVEL
join @nivelet t on t.idvjeter = k.IDNIVELKONVERT
order by k.IDKONVERTIM

 UPDATE k3
   SET k3.IDSKEMKONT = ISNULL(tk.IDKONFIGAMBJENTE, k3.IDSKEMKONT)
 FROM dbo.T_KONFIGAMBJENTE tk 
 JOIN dbo.T_KONFIGAMBJENTE tk2 ON tk.KODKONFIGAMBJENTE=tk2.KODKONFIGAMBJENTE and tk.IDSTATUSDOK=tk2.IDSTATUSDOK
 JOIN t_konfigambjente k3 ON k3.IDSKEMKONT =tk2.idkonfigambjente 
 WHERE tk.IDNDERMARJE=@IDNDERMARJE AND tk2.IDNDERMARJE=@IDNDERMNGA AND k3.IDNDERMARJE=@IDNDERMARJE
 and k3.IDSKEMKONT is not null

  UPDATE k3
   SET k3.IDKONFIGURIMI = ISNULL(tk.IDKONFIGAMBJENTE, k3.IDKONFIGURIMI)
 FROM dbo.T_KONFIGAMBJENTE tk 
 JOIN dbo.T_KONFIGAMBJENTE tk2 ON tk.KODKONFIGAMBJENTE=tk2.KODKONFIGAMBJENTE and tk.IDSTATUSDOK=tk2.IDSTATUSDOK
 JOIN t_konfigambjente k3 ON k3.IDKONFIGURIMI =tk2.idkonfigambjente 
 WHERE tk.IDNDERMARJE=@IDNDERMARJE AND tk2.IDNDERMARJE=@IDNDERMNGA AND k3.IDNDERMARJE=@IDNDERMARJE
 and k3.IDKONFIGURIMI is not null

update gt
set gt.IDKONFIGLUPA=ISNULL(tk.IDKONFIGAMBJENTE,gt.IDKONFIGLUPA)
 FROM dbo.T_GRIDATRUPI gt
 inner join T_GRIDAKOKA gk on gt.GRIDAKOKAID=gk.GRIDKOKAID 
INNER JOIN t_konfigambjente k3 ON  gk.IDKONFIGURIM=k3.IDKONFIGAMBJENTE
INNER JOIN dbo.T_KONFIGAMBJENTE tk2 on gt.IDKONFIGLUPA=tk2.IDKONFIGAMBJENTE
inner join T_KONFIGAMBJENTE tk  ON tk.KODKONFIGAMBJENTE=tk2.KODKONFIGAMBJENTE and tk.IDSTATUSDOK=tk2.IDSTATUSDOK

WHERE tk.IDNDERMARJE=@IDNDERMARJE AND tk2.IDNDERMARJE=@IDNDERMNGA AND k3.IDNDERMARJE=@IDNDERMARJE and gt.IDKONFIGLUPA not in (0,1) 


update atr
set atr.IDKONFIGLUPA=ISNULL(tk.IDKONFIGAMBJENTE,atr.IDKONFIGLUPA)
 FROM dbo.T_ATRIBUTETRUPI atr 
INNER JOIN t_konfigambjente k3 ON  atr.IDKONFIGAMBJENTE=k3.IDKONFIGAMBJENTE
INNER JOIN dbo.T_KONFIGAMBJENTE tk2 on atr.IDKONFIGLUPA=tk2.IDKONFIGAMBJENTE
inner join T_KONFIGAMBJENTE tk  ON tk.KODKONFIGAMBJENTE=tk2.KODKONFIGAMBJENTE and tk.IDSTATUSDOK=tk2.IDSTATUSDOK

WHERE tk.IDNDERMARJE=@IDNDERMARJE AND tk2.IDNDERMARJE=@IDNDERMNGA AND k3.IDNDERMARJE=@IDNDERMARJE and IDKONFIGLUPA<>0 

update lm
set lm.IDKONFIGAMBJENTELUPA=ISNULL(tk.IDKONFIGAMBJENTE,lm.IDKONFIGAMBJENTELUPA),
lm.IDKONFIGAMBJENTE=ISNULL(tkp2.IDKONFIGAMBJENTE,lm.IDKONFIGAMBJENTE)
FROM T_LUPAMULTIPLE lm
inner join dbo.T_GRIDATRUPI gt on lm.GRIDATRUPIID=gt.GRIDATRUPIID
inner join T_GRIDAKOKA gk on gt.GRIDAKOKAID=gk.GRIDKOKAID 
INNER JOIN t_konfigambjente k3 ON  gk.IDKONFIGURIM=k3.IDKONFIGAMBJENTE
INNER JOIN dbo.T_KONFIGAMBJENTE tk2 on lm.IDKONFIGAMBJENTELUPA=tk2.IDKONFIGAMBJENTE
inner join T_KONFIGAMBJENTE tk  ON tk.KODKONFIGAMBJENTE=tk2.KODKONFIGAMBJENTE and tk.IDSTATUSDOK=tk2.IDSTATUSDOK
INNER JOIN dbo.T_KONFIGAMBJENTE tk2p2 on lm.IDKONFIGAMBJENTE=tk2p2.IDKONFIGAMBJENTE
inner join T_KONFIGAMBJENTE tkp2  ON tkp2.KODKONFIGAMBJENTE=tk2p2.KODKONFIGAMBJENTE and tkp2.IDSTATUSDOK=tk2p2.IDSTATUSDOK

WHERE tk.IDNDERMARJE=@IDNDERMARJE AND tk2.IDNDERMARJE=@IDNDERMNGA AND k3.IDNDERMARJE=@IDNDERMARJE and tkp2.IDNDERMARJE=@IDNDERMARJE and tk2p2.IDNDERMARJE=@IDNDERMNGA

 update atr
set atr.VLERA=ISNULL(tk.IDINFOKOKA,0)
 FROM dbo.T_KUSHTEMPLATE atr 
INNER JOIN t_konfigambjente k3 ON  atr.IDKONFIGAMBJENTE=k3.IDKONFIGAMBJENTE
INNER JOIN dbo.T_INFOKOKA tk2 on atr.VLERA=tk2.IDINFOKOKA
inner join T_INFOKOKA tk  ON tk.KODI=tk2.KODI and tk.IDSTATUSDOK=tk2.IDSTATUSDOK
INNER JOIN T_KUSHTE ON atr.IDKUSHT = T_KUSHTE.IDKUSHT
WHERE tk.IDNDERMARJE=@IDNDERMARJE AND tk2.IDNDERMARJE=@IDNDERMNGA AND k3.IDNDERMARJE=@IDNDERMARJE  and T_KUSHTE.KODI IN (''ZIA'',''ZIKF'',''ZILL'')


 update kt
set kt.VLERA=ISNULL(tk.IDKONFIGAMBJENTE,0)
 FROM dbo.T_KUSHTEMPLATE kt 
INNER JOIN t_konfigambjente k3 ON  kt.IDKONFIGAMBJENTE=k3.IDKONFIGAMBJENTE
INNER JOIN dbo.T_KONFIGAMBJENTE tk2 on kt.VLERA=tk2.IDKONFIGAMBJENTE
inner join T_KONFIGAMBJENTE tk  ON tk.KODKONFIGAMBJENTE=tk2.KODKONFIGAMBJENTE and tk.IDSTATUSDOK=tk2.IDSTATUSDOK
INNER JOIN T_KUSHTE ON kt.IDKUSHT = T_KUSHTE.IDKUSHT
WHERE tk.IDNDERMARJE=@IDNDERMARJE AND tk2.IDNDERMARJE=@IDNDERMNGA AND k3.IDNDERMARJE=@IDNDERMARJE  and KODI IN (''ZKDM'',''ZFK'',''DL'',''ZKDM2'',''ZKDP'',''ZRQK'',''ZDAM'', ''NI'',''KVDN'',''LLD'',''SD'',''ZKR'',''ZKDSH'', ''ZFH'') 

Set @Err = @@Error
RETURN @Err
END
');

-- ndermarrjet ekzistuese
SELECT n.IDNIVEL, COUNT(*) AS bosh
INTO #bosh
FROM dbo.T_NIVELREGJKONVERTO k JOIN dbo.T_NIVELREGJISTRIMI n ON n.IDNIVEL = k.IDNIVEL
WHERE k.IDNIVELKONVERT IS NULL AND n.IDNDERMARRJE <> -1
GROUP BY n.IDNIVEL;

SELECT DISTINCT b.IDNIVEL, t.IDNIVEL AS IDNIVELKONVERT
INTO #mungon
FROM #bosh b
JOIN dbo.T_NIVELREGJISTRIMI n ON n.IDNIVEL = b.IDNIVEL
JOIN dbo.T_NIVELREGJISTRIMI mn ON mn.IDNDERMARRJE = -1 AND mn.KODI = n.KODI AND mn.IDKATDOK = n.IDKATDOK AND mn.IDSTATUSDOK <> 2
JOIN dbo.T_NIVELREGJKONVERTO mk ON mk.IDNIVEL = mn.IDNIVEL
JOIN dbo.T_NIVELREGJISTRIMI mt ON mt.IDNIVEL = mk.IDNIVELKONVERT
JOIN dbo.T_NIVELREGJISTRIMI t ON t.IDNDERMARRJE = n.IDNDERMARRJE AND t.KODI = mt.KODI AND t.IDKATDOK = mt.IDKATDOK AND t.IDSTATUSDOK <> 2
WHERE NOT EXISTS (SELECT 1 FROM dbo.T_NIVELREGJKONVERTO e WHERE e.IDNIVEL = b.IDNIVEL AND e.IDNIVELKONVERT = t.IDNIVEL);

DELETE m FROM #mungon m JOIN #bosh b ON b.IDNIVEL = m.IDNIVEL
WHERE (SELECT COUNT(*) FROM #mungon x WHERE x.IDNIVEL = m.IDNIVEL) > b.bosh;

SELECT CAST(k.IDKONVERTIM AS int) AS IDKONVERTIM, CAST(k.IDNIVEL AS int) AS IDNIVEL, CAST(k.IDNIVELKONVERT AS int) AS IDNIVELKONVERT, CAST('hequr' AS varchar(10)) AS veprimi
INTO hequr.T_KONVERTIMET_46
FROM dbo.T_NIVELREGJKONVERTO k
WHERE k.IDNIVELKONVERT IS NULL AND k.IDNIVEL IN (SELECT IDNIVEL FROM #mungon);

DELETE FROM dbo.T_NIVELREGJKONVERTO WHERE IDKONVERTIM IN (SELECT IDKONVERTIM FROM hequr.T_KONVERTIMET_46);

INSERT dbo.T_NIVELREGJKONVERTO (IDNIVEL, IDNIVELKONVERT)
OUTPUT inserted.IDKONVERTIM, inserted.IDNIVEL, inserted.IDNIVELKONVERT, 'shtuar' INTO hequr.T_KONVERTIMET_46
SELECT IDNIVEL, IDNIVELKONVERT FROM #mungon ORDER BY IDNIVEL, IDNIVELKONVERT;
PRINT 'Rregulla konvertimi te shtuara: ' + CAST(@@ROWCOUNT AS varchar(10));

DROP TABLE #bosh; DROP TABLE #mungon;

COMMIT;
