-- 25: faqja Konfigurime Email (Administrimi) rikthehet. U hoq me 07 bashke me historikun e email-eve, por pa te
-- nuk kishte si te vendosej serveri SMTP: resetimi i fjalekalimit, fjalekalimi i gjeneruar dhe njoftimet nuk dergoheshin.
-- Komponenti merr te njejtat ID/menu si me pare (179) dhe cdo rol merr per te te njejtat te drejta qe ka per Webhooks.
-- Ne DRAFT fshihet edhe konfigurimi i vjeter imb.alphaweb@gmail.com (llogari e huaj, nga 2013): cdo klient vendos te vetin.
-- Rollback: 25-rollback-konfigurime-email.sql (konfigurimi i vjeter nuk rikthehet; ai eshte ne .bak-et e vjetra)
SET NOCOUNT ON;
SET XACT_ABORT ON;
BEGIN TRAN;

IF NOT EXISTS (SELECT 1 FROM dbo.T_KOMPONENTE WHERE KOMPONEMRI = 'KonfigurimeEmail.aspx')
BEGIN
    IF EXISTS (SELECT 1 FROM dbo.T_KOMPONENTE WHERE IDKOMPON = 179)
    BEGIN
        RAISERROR('IDKOMPON 179 eshte i zene nga nje komponent tjeter.', 16, 1);
        ROLLBACK;
        RETURN;
    END
    INSERT dbo.T_KOMPONENTE (IDKOMPON, IDMODULI, KOMPONEMRI, KOMPPERSHKRIMI_sq, TIPI, KOMPPERSHKRIMI_en, KOMPPERSHKRIMI_fr)
    VALUES (179, 1, 'KonfigurimeEmail.aspx', 'Konfigurime Email', 1, 'Email Setup', 'Configuration De La Messagerie');
END

INSERT dbo.T_KOMPONENTEPERLLOJLICENCE (IDKOMPONENTE, IDLLOJLICENCE)
SELECT 179, l.IDLLOJLICENCE
FROM (SELECT DISTINCT IDLLOJLICENCE FROM dbo.T_KOMPONENTEPERLLOJLICENCE WHERE IDKOMPONENTE = 20044) l
WHERE NOT EXISTS (SELECT 1 FROM dbo.T_KOMPONENTEPERLLOJLICENCE x WHERE x.IDKOMPONENTE = 179 AND x.IDLLOJLICENCE = l.IDLLOJLICENCE);

INSERT dbo.T_MENUPERKOMPONENTE (IDMENUITEM, IDKOMPONENTE, ID_RENDITJE, POSITION)
SELECT m.IDMENUITEM, 179, m.ID_RENDITJE, 0
FROM (VALUES (3, 0), (27, 2)) m(IDMENUITEM, ID_RENDITJE)
WHERE EXISTS (SELECT 1 FROM dbo.T_MENUITEM i WHERE i.IDMENUITEM = m.IDMENUITEM)
  AND NOT EXISTS (SELECT 1 FROM dbo.T_MENUPERKOMPONENTE x WHERE x.IDKOMPONENTE = 179 AND x.IDMENUITEM = m.IDMENUITEM);

INSERT dbo.T_ROLDREJTATRUPI (IDKOMPONENTE, D_MOD, D_FSH, D_AMB, D_SHTIM, D_GJITHEDOK, D_SHTIMDRAFT, D_MODIFIKIMDRAFT, IDDREJTAKOKA,
                             D_KERKO, D_EKSPORTO, D_PRINTO, D_ARKIVA, D_KONVERTO, D_PEZULLO, D_AUTOKONVERTO)
SELECT 179, w.D_MOD, w.D_FSH, w.D_AMB, w.D_SHTIM, w.D_GJITHEDOK, w.D_SHTIMDRAFT, w.D_MODIFIKIMDRAFT, w.IDDREJTAKOKA,
       w.D_KERKO, w.D_EKSPORTO, w.D_PRINTO, w.D_ARKIVA, w.D_KONVERTO, w.D_PEZULLO, w.D_AUTOKONVERTO
FROM dbo.T_ROLDREJTATRUPI w
WHERE w.IDKOMPONENTE = 20044
  AND NOT EXISTS (SELECT 1 FROM dbo.T_ROLDREJTATRUPI x WHERE x.IDKOMPONENTE = 179 AND x.IDDREJTAKOKA = w.IDDREJTAKOKA);
PRINT CONCAT('Te drejta per Konfigurime Email: ', @@ROWCOUNT);

IF DB_NAME() LIKE 'DRAFT%'
BEGIN
    DELETE dbo.T_KONFIGURIMEMAIL WHERE DERGOEMAILNGA = 'imb.alphaweb@gmail.com';
    PRINT CONCAT('Konfigurime te vjetra email te fshira: ', @@ROWCOUNT);
END

COMMIT;