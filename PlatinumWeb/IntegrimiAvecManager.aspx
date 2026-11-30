<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="IntegrimiAvecManager.aspx.cs" Inherits="PlatinumWeb.IntegrimiAvecManager" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title>Sinkronizimi i të dhënave</title>
    <meta name="viewport" content="width=device-width,initial-scale=1.0" />
    <style>
        .integrimi { max-width: 760px; margin: 24px auto; padding: 0 16px; font-size: 14px; color: var(--avec-text, #f2f2f0); }
        .integrimi h1 { font-size: 20px; font-weight: 600; margin: 0 0 4px; }
        .integrimi .nentitull { color: var(--avec-text-secondary, #a3a3a0); margin: 0 0 20px; }
        .integrimi .karta { background: var(--avec-surface, #1a1a1a); border: 1px solid var(--avec-border, #383838); border-radius: 10px; padding: 18px 20px; margin-bottom: 16px; }
        .integrimi .gjendja { display: inline-flex; align-items: center; gap: 8px; font-weight: 600; padding: 4px 12px; border-radius: 999px; font-size: 13px; }
        .integrimi .gjendja::before { content: ""; width: 8px; height: 8px; border-radius: 50%; background: currentColor; }
        .integrimi .g-aktiv { color: var(--avec-success, #3daa6e); background: rgba(61, 170, 110, 0.14); }
        .integrimi .g-jo { color: var(--avec-text-secondary, #a3a3a0); background: var(--avec-surface-high, #232323); }
        .integrimi .g-gabim { color: var(--avec-error, #e5484d); background: rgba(229, 72, 77, 0.14); }
        .integrimi .g-pauze { color: var(--avec-orange, #e8683a); background: var(--avec-orange-tint, rgba(232, 104, 58, 0.14)); }
        .integrimi dl { display: grid; grid-template-columns: 220px 1fr; gap: 10px 16px; margin: 16px 0 0; }
        .integrimi dt { color: var(--avec-text-secondary, #a3a3a0); }
        .integrimi dd { margin: 0; font-weight: 600; word-break: break-word; }
        .integrimi .gabimi { color: var(--avec-error, #e5484d); font-weight: 400; }
        .integrimi .shenim { color: var(--avec-text-secondary, #a3a3a0); line-height: 1.5; margin: 0; }
        .integrimi .veprime { display: flex; align-items: center; gap: 12px; flex-wrap: wrap; }
        .integrimi .btn-avec { background: var(--avec-orange, #e8683a); color: var(--avec-orange-on, #1a1208); border: 0; border-radius: 8px; padding: 9px 18px; font-weight: 600; cursor: pointer; font: inherit; }
        .integrimi .btn-avec:hover { background: var(--avec-orange-hover, #f07b50); }
        .integrimi .btn-avec[disabled] { opacity: .5; cursor: default; }
        .integrimi .entitetet { padding: 6px 20px; }
        .integrimi .entiteti { display: grid; grid-template-columns: 28px 1fr auto; gap: 4px 12px; align-items: center; padding: 12px 0; border-bottom: 1px solid var(--avec-border, #383838); }
        .integrimi .entiteti:last-child { border-bottom: 0; }
        .integrimi .ikona { width: 24px; height: 24px; border-radius: 50%; display: inline-flex; align-items: center; justify-content: center; font-weight: 700; font-size: 13px; }
        .integrimi .ikona.ok { background: rgba(61, 170, 110, 0.18); color: var(--avec-success, #3daa6e); }
        .integrimi .ikona.gabim { background: rgba(229, 72, 77, 0.18); color: var(--avec-error, #e5484d); }
        .integrimi .ikona.pritje { background: var(--avec-surface-high, #232323); color: var(--avec-text-secondary, #a3a3a0); }
        .integrimi .entiteti .emri { font-weight: 600; }
        .integrimi .entiteti .emri small { font-weight: 400; color: var(--avec-text-secondary, #a3a3a0); margin-left: 6px; }
        .integrimi .entiteti .koha { color: var(--avec-text-secondary, #a3a3a0); font-size: 13px; text-align: right; }
        .integrimi .entiteti .arsyeja { grid-column: 2 / 4; color: var(--avec-error, #e5484d); font-size: 13px; word-break: break-word; }
        @media (max-width: 600px) { .integrimi dl { grid-template-columns: 1fr; gap: 2px; } .integrimi dd { margin-bottom: 10px; } }
    </style>
</head>
<body id="trupi" runat="server">
    <form id="form1" runat="server">
        <div class="integrimi">
            <h1>Sinkronizimi i të dhënave</h1>
            <p class="nentitull">Artikujt, klientët, magazinat, kategoritë dhe grupet e kësaj ndërmarrjeje dërgohen në Avec Manager (POS) pas çdo ndryshimi.</p>

            <div class="karta">
                <span id="lblGjendja" runat="server" class="gjendja g-jo">Jo aktiv</span>
                <asp:PlaceHolder ID="phJoAktiv" runat="server">
                    <p class="shenim" style="margin-top:14px" id="lblJoAktiv" runat="server"></p>
                </asp:PlaceHolder>
                <asp:PlaceHolder ID="phAktiv" runat="server" Visible="false">
                    <dl>
                        <dt>Kompania në Avec Manager</dt><dd id="lblKompania" runat="server"></dd>
                        <dt>Sinkronizimi i plotë i fundit</dt><dd id="lblSyncPlote" runat="server"></dd>
                        <dt>Dërgimi i fundit</dt><dd id="lblSyncFundit" runat="server"></dd>
                        <dt>Ndryshime në pritje</dt><dd id="lblNePritje" runat="server"></dd>
                        <dt>Gabimi i fundit</dt><dd id="lblGabimi" runat="server"></dd>
                    </dl>
                </asp:PlaceHolder>
            </div>

            <asp:PlaceHolder ID="phEntitetet" runat="server" Visible="false">
                <div class="karta entitetet">
                    <asp:Literal ID="litEntitetet" runat="server" />
                </div>
            </asp:PlaceHolder>

            <asp:PlaceHolder ID="phVeprime" runat="server" Visible="false">
                <div class="karta">
                    <div class="veprime">
                        <asp:Button ID="btnSyncPlote" runat="server" CssClass="btn-avec" Text="Sync i plotë"
                            OnClick="btnSyncPlote_Click" OnClientClick="return confirm('Të krahasohen të gjitha të dhënat me Avec Manager?');" />
                        <span class="shenim" id="lblVeprimi" runat="server">Krahason të gjitha të dhënat me ato të dërguara dhe dërgon vetëm ndryshimet, plus fshirjet e atyre që nuk ekzistojnë më këtu.</span>
                    </div>
                </div>
            </asp:PlaceHolder>
            <p class="shenim">Lidhja e ndërmarrjes me kompaninë bëhet te Avec Manager &gt; Data Source (kodi i ndërmarrjes).</p>
        </div>
    </form>
    <script>
        // gjendja rifreskohet vete sa kohe ka pune ne pritje
        (function () {
            var b = document.body.getAttribute('data-rifresko');
            if (b) setTimeout(function () { location.href = location.pathname; }, parseInt(b, 10));
        })();
    </script>
</body>
</html>
