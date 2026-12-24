<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Fiskalizimi.aspx.cs" Inherits="PlatinumWeb.Fiskalizimi" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title>Fiskalizimi (easyPOS)</title>
    <link href="css/font-awesome-4.3.0/css/font-awesome.min.css" rel="stylesheet" />
    <meta name="viewport" content="width=device-width,initial-scale=1.0" />
    <style>
        .fsk { max-width: 1240px; margin: 24px auto; padding: 0 16px; font-size: 14px; color: var(--avec-text, #f2f2f0); }
        .fsk h1 { font-size: 20px; font-weight: 600; margin: 0 0 4px; }
        .fsk .nentitull { color: var(--avec-text-secondary, #a3a3a0); margin: 0 0 18px; line-height: 1.5; }
        .fsk .karta { background: var(--avec-surface, #1a1a1a); border: 1px solid var(--avec-border, #383838); border-radius: 10px; padding: 16px 18px; margin-bottom: 14px; }
        .fsk .numrat { display: flex; gap: 12px; flex-wrap: wrap; }
        .fsk .numri { flex: 1 1 150px; background: var(--avec-surface, #1a1a1a); border: 1px solid var(--avec-border, #383838); border-radius: 10px; padding: 12px 16px; }
        .fsk .numri b { display: block; font-size: 22px; font-weight: 700; }
        .fsk .numri span { color: var(--avec-text-secondary, #a3a3a0); font-size: 13px; }
        .fsk .numri.gabim b { color: var(--avec-error, #e5484d); }
        .fsk .numri.ok b { color: var(--avec-success, #3daa6e); }
        .fsk .numri.pritje b { color: var(--avec-orange, #e8683a); }
        .fsk .filtrat { display: flex; gap: 10px; align-items: end; flex-wrap: wrap; }
        .fsk label { display: flex; flex-direction: column; gap: 4px; color: var(--avec-text-secondary, #a3a3a0); font-size: 12px; }
        .fsk select, .fsk input[type=date], .fsk input[type=text], .fsk input[type=password] { background: var(--avec-surface-high, #232323); color: var(--avec-text, #f2f2f0); border: 1px solid var(--avec-border, #383838); border-radius: 8px; padding: 7px 10px; font: inherit; }
        .fsk .btn-avec { background: var(--avec-orange, #e8683a); color: var(--avec-orange-on, #1a1208); border: 0; border-radius: 8px; padding: 8px 16px; font-weight: 600; cursor: pointer; font: inherit; }
        .fsk .btn-avec:hover { background: var(--avec-orange-hover, #f07b50); }
        .fsk .btn-dyte { background: transparent; color: var(--avec-text, #f2f2f0); border: 1px solid var(--avec-border, #383838); border-radius: 8px; padding: 7px 14px; cursor: pointer; font: inherit; }
        .fsk .btn-dyte:hover { border-color: var(--avec-orange, #e8683a); }
        .fsk .btn-vogel { padding: 3px 10px; font-size: 12px; }
        .fsk table { width: 100%; border-collapse: collapse; }
        .fsk th { text-align: left; color: var(--avec-text-secondary, #a3a3a0); font-weight: 600; font-size: 12px; padding: 8px; border-bottom: 1px solid var(--avec-border, #383838); white-space: nowrap; }
        .fsk td { padding: 8px; border-bottom: 1px solid var(--avec-border, #2c2c2c); vertical-align: top; }
        .fsk td.nr { text-align: right; white-space: nowrap; }
        .fsk .st { display: inline-block; padding: 2px 10px; border-radius: 999px; font-size: 12px; font-weight: 600; white-space: nowrap; }
        .fsk .st0, .fsk .st4 { color: var(--avec-orange, #e8683a); background: rgba(232, 104, 58, .14); }
        .fsk .st1 { color: var(--avec-success, #3daa6e); background: rgba(61, 170, 110, .14); }
        .fsk .st2 { color: var(--avec-error, #e5484d); background: rgba(229, 72, 77, .14); }
        .fsk .st3 { color: var(--avec-text-secondary, #a3a3a0); background: var(--avec-surface-high, #232323); }
        .fsk .gabimi { color: var(--avec-error, #e5484d); font-size: 12.5px; max-width: 360px; word-break: break-word; }
        .fsk .zbehur { color: var(--avec-text-secondary, #a3a3a0); font-size: 12px; }
        .fsk a { color: var(--avec-orange, #e8683a); }
        .fsk .bosh { text-align: center; color: var(--avec-text-secondary, #a3a3a0); padding: 28px; }
        .fsk .mesazh { margin: 0 0 12px; color: var(--avec-text-secondary, #a3a3a0); }
        .fsk .paqasje { text-align: center; padding: 36px 28px; }
        .fsk .paqasje .fa { color: var(--avec-orange, #e8683a); font-size: 30px; }
        .fsk .paqasje h2 { font-size: 18px; margin: 12px 0 8px; }
        .fsk .paqasje p { color: var(--avec-text-secondary, #a3a3a0); line-height: 1.6; margin: 0 auto; max-width: 580px; }
        .fsk h2 { font-size: 15px; font-weight: 600; margin: 0 0 4px; }
        .fsk .karta > p { color: var(--avec-text-secondary, #a3a3a0); margin: 0 0 10px; line-height: 1.5; }
        .fsk .veprimet { white-space: nowrap; }
        .fsk .mesazh.keq { color: var(--avec-error, #e5484d); }
        .fsk .mesazh.mire { color: var(--avec-success, #3daa6e); }
        .fsk .token { width: 260px; }
    </style>
</head>
<body id="trupi" runat="server">
    <form id="form1" runat="server" autocomplete="off">
        <div class="fsk">
            <h1>Fiskalizimi (easyPOS)</h1>
            <p class="nentitull">Faturat, autofaturat dhe veprimet e arkës fiskalizohen me token-in e easyPOS të degës administrative.
                Kur easyPOS ose tatimet nuk përgjigjen, dokumenti mbetet në pritje dhe provohet vetë përsëri.</p>
            <p class="mesazh" id="lblMesazhi" runat="server" visible="false" enableviewstate="false"></p>
            <p class="mesazh" id="lblPaAktiv" runat="server" visible="false">Fiskalizimi nuk është aktiv për këtë ndërmarrje: aktivizojeni te Administrimi &gt; Ndërmarrjet.</p>

            <asp:PlaceHolder ID="phKonfigurimi" runat="server">
                <div class="karta">
                    <h2>Token-i i degëve</h2>
                    <p>"Prova (dev)" nuk dërgon fatura reale; "Reale (prod)" i fiskalizon te tatimet. Secili mjedis ka token-in e vet. Token-i i ruajtur nuk shfaqet më.</p>
                    <asp:Repeater ID="rptDeget" runat="server" OnItemCommand="rptDeget_ItemCommand" OnItemDataBound="rptDeget_ItemDataBound">
                        <HeaderTemplate><table><thead><tr><th>Dega</th><th>Gjendja</th><th>Mjedisi</th><th>Token-i</th><th></th></tr></thead><tbody></HeaderTemplate>
                        <ItemTemplate>
                            <tr>
                                <td><%# Server.HtmlEncode((string)Eval("Kodi")) %><div class="zbehur"><%# Server.HtmlEncode((string)Eval("Pershkrimi")) %></div></td>
                                <td><%# GjendjaTokenit(Container.DataItem) %></td>
                                <td>
                                    <asp:DropDownList ID="cmbMjedisi" runat="server">
                                        <asp:ListItem Value="dev" Text="Prova (dev)" />
                                        <asp:ListItem Value="prod" Text="Reale (prod)" />
                                    </asp:DropDownList>
                                </td>
                                <td><asp:TextBox ID="txtToken" runat="server" TextMode="Password" CssClass="token" autocomplete="new-password" /></td>
                                <td class="veprimet">
                                    <asp:Button runat="server" CssClass="btn-avec" Text="Ruaj" CommandName="ruaj" CommandArgument='<%# Eval("IdDege") %>' />
                                    <asp:Button runat="server" CssClass="btn-dyte" Text="Provo lidhjen" CommandName="provo" CommandArgument='<%# Eval("IdDege") %>' Visible='<%# Eval("KaToken") %>' />
                                    <asp:Button runat="server" CssClass="btn-dyte" Text="Hiq" CommandName="hiq" CommandArgument='<%# Eval("IdDege") %>' Visible='<%# Eval("KaToken") %>' OnClientClick="return confirm('Të hiqet token-i i kësaj dege? Faturat e saj nuk fiskalizohen më.');" />
                                </td>
                            </tr>
                        </ItemTemplate>
                        <FooterTemplate></tbody></table></FooterTemplate>
                    </asp:Repeater>
                </div>
                <asp:PlaceHolder ID="phBankat" runat="server">
                    <div class="karta">
                        <h2>Bankat në faturën elektronike</h2>
                        <p>Bankat e shënuara "Shfaq në e-invoice". Llogaria del në faturë vetëm kur ka kodin SWIFT; pa të, pagesa dërgohet si transfertë pa llogari.</p>
                        <asp:Repeater ID="rptBankat" runat="server" OnItemCommand="rptBankat_ItemCommand">
                            <HeaderTemplate><table><thead><tr><th>Banka</th><th>IBAN / llogaria</th><th>SWIFT</th><th></th></tr></thead><tbody></HeaderTemplate>
                            <ItemTemplate>
                                <tr>
                                    <td><%# Server.HtmlEncode(Convert.ToString(Eval("EMERBANKA"))) %></td>
                                    <td><%# Server.HtmlEncode(Convert.ToString(Eval("LLOGARIA"))) %></td>
                                    <td><asp:TextBox ID="txtSwift" runat="server" MaxLength="11" Text='<%# Eval("SWIFT") %>' /></td>
                                    <td><asp:Button runat="server" CssClass="btn-dyte" Text="Ruaj" CommandName="ruaj" CommandArgument='<%# Eval("IDBANKA") %>' /></td>
                                </tr>
                            </ItemTemplate>
                            <FooterTemplate></tbody></table></FooterTemplate>
                        </asp:Repeater>
                    </div>
                </asp:PlaceHolder>
            </asp:PlaceHolder>

            <div class="karta">
                <div class="filtrat">
                    <label>Statusi
                        <select id="cmbStatusi" runat="server">
                            <option value="">Të gjitha</option>
                            <option value="0">Në pritje</option>
                            <option value="1">Të fiskalizuara</option>
                            <option value="2">Të refuzuara</option>
                            <option value="3">Presin EIC-in</option>
                        </select>
                    </label>
                    <label>Nga data <input type="date" id="txtNga" runat="server" /></label>
                    <label>Deri më <input type="date" id="txtDeri" runat="server" /></label>
                    <asp:Button ID="btnKerko" runat="server" CssClass="btn-avec" Text="Shfaq" />
                </div>
            </div>
            <div class="karta" style="padding:6px 8px">
                <asp:Repeater ID="rptDokumentet" runat="server" OnItemCommand="rptDokumentet_ItemCommand">
                    <HeaderTemplate><table><thead><tr><th>Koha</th><th>Lloji</th><th>Dokumenti</th><th style="text-align:right">Totali</th><th>Nr. fiskal</th><th>Statusi</th><th></th></tr></thead><tbody></HeaderTemplate>
                    <ItemTemplate>
                        <tr>
                            <td><%# Eval("DTKRIJIMI", "{0:dd.MM.yyyy HH:mm}") %></td>
                            <td><%# Lloji(Container.DataItem) %></td>
                            <td><%# Dokumenti(Container.DataItem) %></td>
                            <td class="nr"><%# Eval("TOTALI", "{0:#,##0.00}") %></td>
                            <td><%# NrFiskal(Container.DataItem) %></td>
                            <td><%# Statusi(Container.DataItem) %></td>
                            <td><asp:Button runat="server" CssClass="btn-dyte btn-vogel" Text="Provo tani" CommandName="riprovo" CommandArgument='<%# Eval("ID") %>' Visible='<%# Riprovohet(Container.DataItem) %>' /></td>
                        </tr>
                    </ItemTemplate>
                    <FooterTemplate></tbody></table></FooterTemplate>
                </asp:Repeater>
                <div class="bosh" id="lblBosh" runat="server">Nuk ka dokumente për filtrat e zgjedhur.</div>
            </div>
        </div>
    </form>
</body>
</html>
