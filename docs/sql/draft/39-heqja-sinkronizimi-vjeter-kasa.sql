/*
  DRAFT 39 (2026-12-20): heqja e sinkronizimit te vjeter te kases/POS dhe e printimit ne kase fiskale (Alkid: "hiqi qafe").
    - procedurat prc_Integrim_* te sinkronizimit te vjeter (*PasDatesSeFundit, import/eksport, punonjes, licence ...):
      programi nuk i therret me (vetem prc_Integrim_fotoNgaArkiv mbetet),
    - T_NRAUTOM_DERGUARMOBILE (e perdorte vetem prc_Integrim_merrNrAutomatikPasDatesFundit),
    - T_DERGIME_NE_KASE (statuset e printimit ne kase fiskale) me procedurat e saj dhe dy listat "te paprintuara".
  Integrimi i ri AVEC POS -> Accounting (T_POS_SHITJE, T_INTEGRIM_FIREBASE*, ShitjetPos) nuk preket.
  Konfigurimi i kasave/peshoreve (T_KONFIGURIMKASA ...) mbetet: aty ruhet edhe skema e barkodit te peshores.

  Asgje nuk fshihet: objektet kalojne ne skemen [hequr] (bashke me rreshtat e tabelave).
  Nje objekt mbetet ne dbo nese e permend ende nje objekt tjeter i dbo qe nuk hiqet (raport ne fund).
    - kthimi mbrapsht: 39-rollback-heqja-sinkronizimi-vjeter-kasa.sql
  Run: avec-db-upgrade.ps1 (manifest draft-39) ose sqlcmd -S localhost\HERACLES -d DRAFT -E -C -b -f 65001 -i 39-heqja-sinkronizimi-vjeter-kasa.sql
*/
SET XACT_ABORT ON;
SET NOCOUNT ON;

IF SCHEMA_ID('hequr') IS NULL EXEC('CREATE SCHEMA hequr');
IF OBJECT_ID('hequr.T_OBJEKTE_39') IS NOT NULL
BEGIN
    RAISERROR('Skripti 39 eshte ekzekutuar tashme ne kete databaze (hequr.T_OBJEKTE_39 ekziston).', 16, 1);
    RETURN;
END

-- teksti i moduleve te dbo merret nje here, jashte transaksionit
SELECT m.object_id, m.definition INTO #mod
FROM sys.sql_modules m JOIN sys.objects o ON o.object_id = m.object_id
WHERE o.schema_id = SCHEMA_ID('dbo')
  AND (m.definition LIKE N'%prc[_]Integrim[_]%' OR m.definition LIKE N'%DERGIME[_]NE[_]KASE%'
       OR m.definition LIKE N'%DERGUARMOBILE%' OR m.definition LIKE N'%DokPaPrintuar%');   -- vetem modulet qe mund t'i permendin

BEGIN TRAN;

CREATE TABLE hequr.T_OBJEKTE_39 (emri sysname PRIMARY KEY, lloji varchar(2) NOT NULL);
CREATE TABLE hequr.T_MBETEN_39 (emri sysname PRIMARY KEY, arsye nvarchar(400) NOT NULL);

CREATE TABLE #obj (id int PRIMARY KEY, emri sysname NOT NULL, lloji varchar(2) NOT NULL);
INSERT #obj (id, emri, lloji)
SELECT o.object_id, o.name, RTRIM(o.type)
FROM sys.objects o
WHERE o.schema_id = SCHEMA_ID('dbo')
  AND (   (o.type = 'P' AND o.name LIKE 'prc[_]Integrim[_]%' AND o.name <> 'prc_Integrim_fotoNgaArkiv')
       OR (o.type = 'P' AND o.name LIKE 'prc[_]T[_]DERGIME[_]NE[_]KASE[_]%')
       OR (o.type = 'P' AND o.name IN ('prc_T_KOKASHITJE_merrGjitheRegjistrimDokumentashDokPaPrintuar',
                                       'prc_T_VEPRIMBANKAKOKA_merrGjitheVeprimetBankaDokPaPrintuar'))
       OR (o.type = 'U' AND o.name IN ('T_NRAUTOM_DERGUARMOBILE', 'T_DERGIME_NE_KASE')));

-- nje objekt mbetet nese e perdor (me emer ne tekst apo me celes te huaj) dicka ne dbo qe nuk hiqet; perseritet derisa lista te mos ndryshoje
DECLARE @n int = 1;
WHILE @n > 0
BEGIN
    INSERT hequr.T_MBETEN_39 (emri, arsye)
    SELECT o.emri, N'emri ne tekstin e ' + MIN(OBJECT_NAME(m.object_id))
    FROM #obj o JOIN #mod m ON m.definition LIKE N'%' + REPLACE(o.emri, '_', '[_]') + N'[^A-Za-z0-9_]%'
    WHERE m.object_id NOT IN (SELECT id FROM #obj) AND m.object_id <> o.id
      AND NOT EXISTS (SELECT 1 FROM sys.triggers tr WHERE tr.object_id = m.object_id AND tr.parent_id IN (SELECT id FROM #obj))
    GROUP BY o.emri;
    SET @n = @@ROWCOUNT;

    INSERT hequr.T_MBETEN_39 (emri, arsye)
    SELECT o.emri, N'celes i huaj nga ' + MIN(OBJECT_NAME(fk.parent_object_id))
    FROM #obj o JOIN sys.foreign_keys fk ON fk.referenced_object_id = o.id
    WHERE fk.parent_object_id NOT IN (SELECT id FROM #obj) AND OBJECT_SCHEMA_NAME(fk.parent_object_id) = 'dbo'
      AND o.emri NOT IN (SELECT emri FROM hequr.T_MBETEN_39)
    GROUP BY o.emri;
    SET @n += @@ROWCOUNT;

    DELETE FROM #obj WHERE emri IN (SELECT emri FROM hequr.T_MBETEN_39);
END

INSERT hequr.T_OBJEKTE_39 (emri, lloji) SELECT emri, lloji FROM #obj;

DECLARE @emri sysname, @sql nvarchar(max), @vjeter nvarchar(300), @ri sysname;
DECLARE k CURSOR LOCAL FAST_FORWARD FOR SELECT emri FROM hequr.T_OBJEKTE_39;
OPEN k; FETCH NEXT FROM k INTO @emri;
WHILE @@FETCH_STATUS = 0
BEGIN
    -- klientet e sjelle me schema-sync kane ne hequr nje version te vjeter me te njejtin emer: ruhet si <emri>_para39
    SET @vjeter = N'hequr.' + QUOTENAME(@emri);
    IF OBJECT_ID(@vjeter) IS NOT NULL
    BEGIN
        SET @ri = LEFT(@emri, 120) + N'_para39';
        EXEC sp_rename @vjeter, @ri, 'OBJECT';
    END
    SET @sql = N'ALTER SCHEMA hequr TRANSFER dbo.' + QUOTENAME(@emri) + N';';
    EXEC (@sql);
    FETCH NEXT FROM k INTO @emri;
END
CLOSE k; DEALLOCATE k;

COMMIT;

SELECT lloji, COUNT(*) AS te_hequra FROM hequr.T_OBJEKTE_39 GROUP BY lloji;
SELECT emri AS mbetet, arsye FROM hequr.T_MBETEN_39;
