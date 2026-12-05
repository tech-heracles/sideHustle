<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ShitjetPos.aspx.cs" Inherits="PlatinumWeb.ShitjetPos" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title>Shitjet nga POS</title>
    <link href="css/font-awesome-4.3.0/css/font-awesome.min.css" rel="stylesheet" />
    <meta name="viewport" content="width=device-width,initial-scale=1.0" />
    <style>
        .shp { max-width: 1240px; margin: 24px auto; padding: 0 16px; font-size: 14px; color: var(--avec-text, #f2f2f0); }
        .shp h1 { font-size: 20px; font-weight: 600; margin: 0 0 4px; }
        .shp .nentitull { color: var(--avec-text-secondary, #a3a3a0); margin: 0 0 18px; line-height: 1.5; }
        .shp .karta { background: var(--avec-surface, #1a1a1a); border: 1px solid var(--avec-border, #383838); border-radius: 10px; padding: 16px 18px; margin-bottom: 14px; }
        .shp .numrat { display: flex; gap: 12px; flex-wrap: wrap; }
        .shp .numri { flex: 1 1 150px; background: var(--avec-surface, #1a1a1a); border: 1px solid var(--avec-border, #383838); border-radius: 10px; padding: 12px 16px; }
        .shp .numri b { display: block; font-size: 22px; font-weight: 700; }
        .shp .numri span { color: var(--avec-text-secondary, #a3a3a0); font-size: 13px; }
        .shp .numri.gabim b { color: var(--avec-error, #e5484d); }
        .shp .numri.ok b { color: var(--avec-success, #3daa6e); }
        .shp .numri.pritje b { color: var(--avec-orange, #e8683a); }
        .shp .filtrat { display: flex; gap: 10px; align-items: end; flex-wrap: wrap; }
        .shp label { display: flex; flex-direction: column; gap: 4px; color: var(--avec-text-secondary, #a3a3a0); font-size: 12px; }
        .shp select, .shp input[type=date] { background: var(--avec-surface-high, #232323); color: var(--avec-text, #f2f2f0); border: 1px solid var(--avec-border, #383838); border-radius: 8px; padding: 7px 10px; font: inherit; }
        .shp .btn-avec { background: var(--avec-orange, #e8683a); color: var(--avec-orange-on, #1a1208); border: 0; border-radius: 8px; padding: 8px 16px; font-weight: 600; cursor: pointer; font: inherit; }
        .shp .btn-avec:hover { background: var(--avec-orange-hover, #f07b50); }
        .shp .btn-dyte { background: transparent; color: var(--avec-text, #f2f2f0); border: 1px solid var(--avec-border, #383838); border-radius: 8px; padding: 7px 14px; cursor: pointer; font: inherit; }
        .shp .btn-dyte:hover { border-color: var(--avec-orange, #e8683a); }
        .shp .btn-vogel { padding: 3px 10px; font-size: 12px; }
        .shp table { width: 100%; border-collapse: collapse; }
        .shp th { text-align: left; color: var(--avec-text-secondary, #a3a3a0); font-weight: 600; font-size: 12px; padding: 8px; border-bottom: 1px solid var(--avec-border, #383838); white-space: nowrap; }
        .shp td { padding: 8px; border-bottom: 1px solid var(--avec-border, #2c2c2c); vertical-align: top; }
        .shp td.nr { text-align: right; white-space: nowrap; }
        .shp .st { display: inline-block; padding: 2px 10px; border-radius: 999px; font-size: 12px; font-weight: 600; white-space: nowrap; }
        .shp .st0, .shp .st4 { color: var(--avec-orange, #e8683a); background: rgba(232, 104, 58, .14); }
        .shp .st1 { color: var(--avec-success, #3daa6e); background: rgba(61, 170, 110, .14); }
        .shp .st2 { color: var(--avec-error, #e5484d); background: rgba(229, 72, 77, .14); }
        .shp .st3 { color: var(--avec-text-secondary, #a3a3a0); background: var(--avec-surface-high, #232323); }
        .shp .gabimi { color: var(--avec-error, #e5484d); font-size: 12.5px; max-width: 360px; word-break: break-word; }
        .shp .zbehur { color: var(--avec-text-secondary, #a3a3a0); font-size: 12px; }
        .shp a { color: var(--avec-orange, #e8683a); }
        .shp .bosh { text-align: center; color: var(--avec-text-secondary, #a3a3a0); padding: 28px; }
        .shp .mesazh { margin: 0 0 12px; color: var(--avec-text-secondary, #a3a3a0); }
        .shp .paqasje { text-align: center; padding: 36px 28px; }
        .shp .paqasje .fa { color: var(--avec-orange, #e8683a); font-size: 30px; }
        .shp .paqasje h2 { font-size: 18px; margin: 12px 0 8px; }
        .shp .paqasje p { color: var(--avec-text-secondary, #a3a3a0); line-height: 1.6; margin: 0 auto; max-width: 580px; }
    </style>
</head>
<body id="trupi" runat="server">
    <form id="form1" runat="server">
        <div class="shp">
            <asp:PlaceHolder ID="phPaQasje" runat="server" Visible="false">
                <div class="karta paqasje">
                    <i class="fa fa-lock"></i>
                    <h2 id="lblPaQasjeTitull" runat="server"></h2>
                    <p id="lblPaQasje" runat="server"></p>
                </div>
            </asp:PlaceHolder>
            <asp:PlaceHolder ID="phFaqja" runat="server">
                <h1>Shitjet nga POS</h1>
                <p class="nentitull">Faturat dhe kthimet e AVEC POS regjistrohen këtu automatikisht si fatura shitjeje me dalje magazine dhe kontabilizim.
                    Ato me gabim riprovohen çdo orë; pasi të rregulloni shkakun (p.sh. artikulli ose magazina që mungon), shtypni "Riprovo".</p>
                <p class="mesazh" id="lblMesazhi" runat="server" visible="false"></p>
                <div class="numrat" style="margin-bottom:14px">
                    <div class="numri pritje"><b id="lblNePritje" runat="server">0</b><span>Në pritje</span></div>
                    <div class="numri ok"><b id="lblRegjistruar" runat="server">0</b><span>Të regjistruara</span></div>
                    <div class="numri gabim"><b id="lblGabime" runat="server">0</b><span>Me gabim</span></div>
                    <div class="numri"><b id="lblAnashkaluar" runat="server">0</b><span>Të anashkaluara</span></div>
                </div>
                <div class="karta">
                    <div class="filtrat">
                        <label>Statusi
                            <select id="cmbStatusi" runat="server">
                                <option value="">Të gjitha</option>
                                <option value="0">Në pritje</option>
                                <option value="1">Të regjistruara</option>
                                <option value="2">Me gabim</option>
                                <option value="3">Të anashkaluara</option>
                                <option value="4">Presin mbylljen e ditës</option>
                            </select>
                        </label>
                        <label>Nga data <input type="date" id="txtNga" runat="server" /></label>
                        <label>Deri më <input type="date" id="txtDeri" runat="server" /></label>
                        <asp:Button ID="btnKerko" runat="server" CssClass="btn-avec" Text="Shfaq" OnClick="btnKerko_Click" />
                        <asp:Button ID="btnRiprovoTeGjitha" runat="server" CssClass="btn-dyte" Text="Riprovo të gjitha me gabim" OnClick="btnRiprovoTeGjitha_Click" />
                    </div>
                </div>
                <div class="karta" style="padding:6px 8px">
                    <asp:Literal ID="litTabela" runat="server" />
                </div>
            </asp:PlaceHolder>
        </div>
    </form>
</body>
</html>
