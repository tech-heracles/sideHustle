/*
  Rikthimi i 48-nivelet-e-tvsh-se.sql: fshihen vetem nivelet qe shtoi 48 dhe kthehet teksti i vjeter i procedures.
  Niveli qe eshte perdorur nderkohe (artikull, fature, klient, llogari...) nuk fshihet: behet joaktiv dhe tregohet ne fund.
  Per ta ekzekutuar perseri 48 me avec-db-upgrade.ps1 fshi rreshtin e tij (ID = 'draft-48') nga dbo.T_AVEC_SKEMA.
  Run: sqlcmd -S localhost\HERACLES -d DRAFT -E -C -b -I -f 65001 -i 48-rollback-nivelet-e-tvsh-se.sql
*/
SET XACT_ABORT OFF;
SET NOCOUNT ON;
SET QUOTED_IDENTIFIER ON;
SET ANSI_NULLS ON;

IF OBJECT_ID('hequr.T_TAKSAT_48') IS NULL
BEGIN
    PRINT 'Nuk ka asgje per te kthyer: hequr.T_TAKSAT_48 nuk ekziston.';
    RETURN;
END

DECLARE @t nvarchar(max) = (SELECT TOP (1) TEKSTI FROM hequr.T_PROCEDURA_48);
IF @t IS NOT NULL
BEGIN
    SET @t = STUFF(@t, CHARINDEX('CREATE', @t), 6, 'ALTER');
    EXEC (@t);
    IF @@ERROR <> 0 RETURN;
END

DECLARE @id numeric(18,0), @kodi varchar(20), @nd numeric(18,0);
DECLARE r CURSOR LOCAL STATIC FOR SELECT IDTAKSA, KODI, IDNDERM FROM hequr.T_TAKSAT_48;
OPEN r; FETCH NEXT FROM r INTO @id, @kodi, @nd;
WHILE @@FETCH_STATUS = 0
BEGIN
    BEGIN TRY
        IF EXISTS (SELECT 1 FROM dbo.T_ARTIKUJ_NDRYSHIMTVSH WHERE IDTVSHNGA = @id OR IDTVSHNE = @id) THROW 50048, 'i perdorur', 1;
        DELETE FROM dbo.T_TAKSAT WHERE IDTAKSA = @id;   -- celesat e huaj nuk e lejojne kur eshte i perdorur
    END TRY
    BEGIN CATCH
        UPDATE dbo.T_TAKSAT SET AKTIV = 0, DTMODIFIKIMI = GETDATE() WHERE IDTAKSA = @id;
        PRINT CONCAT('Niveli "', @kodi, '" i ndermarrjes ', @nd, ' eshte i perdorur: u be joaktiv, nuk u fshi.');
    END CATCH
    FETCH NEXT FROM r INTO @id, @kodi, @nd;
END
CLOSE r; DEALLOCATE r;

DROP TABLE hequr.T_TAKSAT_48;
DROP TABLE hequr.T_PROCEDURA_48;
