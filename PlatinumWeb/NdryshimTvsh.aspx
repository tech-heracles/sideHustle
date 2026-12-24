<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="NdryshimTvsh.aspx.cs" Inherits="PlatinumWeb.NdryshimTvshFaqe" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title>Ndrysho TVSH-në e artikujve</title>
    <meta name="viewport" content="width=device-width,initial-scale=1.0" />
    <style>
        .tv { max-width: 1240px; margin: 24px auto; padding: 0 16px; font-size: 14px; color: var(--avec-text, #f2f2f0); }
        .tv h1 { font-size: 20px; font-weight: 600; margin: 0 0 4px; }
        .tv .nentitull { color: var(--avec-text-secondary, #a3a3a0); margin: 0 0 18px; line-height: 1.5; }
        .tv .karta { background: var(--avec-surface, #1a1a1a); border: 1px solid var(--avec-border, #383838); border-radius: 10px; padding: 16px 18px; margin-bottom: 14px; }
        .tv .filtrat { display: flex; gap: 10px; align-items: end; flex-wrap: wrap; }
        .tv label { display: flex; flex-direction: column; gap: 4px; color: var(--avec-text-secondary, #a3a3a0); font-size: 12px; }
        .tv select, .tv input[type=date], .tv input[type=text], .tv input[type=password] { background: var(--avec-surface-high, #232323); color: var(--avec-text, #f2f2f0); border: 1px solid var(--avec-border, #383838); border-radius: 8px; padding: 7px 10px; font: inherit; }
        .tv .btn-avec { background: var(--avec-orange, #e8683a); color: var(--avec-orange-on, #1a1208); border: 0; border-radius: 8px; padding: 8px 16px; font-weight: 600; cursor: pointer; font: inherit; }
        .tv .btn-avec:hover { background: var(--avec-orange-hover, #f07b50); }
        .tv .btn-dyte { background: transparent; color: var(--avec-text, #f2f2f0); border: 1px solid var(--avec-border, #383838); border-radius: 8px; padding: 7px 14px; cursor: pointer; font: inherit; }
        .tv .btn-dyte:hover { border-color: var(--avec-orange, #e8683a); }
        .tv .btn-vogel { padding: 3px 10px; font-size: 12px; }
        .tv table { width: 100%; border-collapse: collapse; }
        .tv th { text-align: left; color: var(--avec-text-secondary, #a3a3a0); font-weight: 600; font-size: 12px; padding: 8px; border-bottom: 1px solid var(--avec-border, #383838); white-space: nowrap; }
        .tv td { padding: 8px; border-bottom: 1px solid var(--avec-border, #2c2c2c); vertical-align: top; }
        .tv td.nr { text-align: right; white-space: nowrap; }
        .tv .zbehur { color: var(--avec-text-secondary, #a3a3a0); font-size: 12px; }
        .tv a { color: var(--avec-orange, #e8683a); }
        .tv .bosh { text-align: center; color: var(--avec-text-secondary, #a3a3a0); padding: 28px; }
        .tv .mesazh { margin: 0 0 12px; color: var(--avec-text-secondary, #a3a3a0); }
        .tv h2 { font-size: 15px; font-weight: 600; margin: 0 0 4px; }
        .tv .karta > p { color: var(--avec-text-secondary, #a3a3a0); margin: 0 0 10px; line-height: 1.5; }
        .tv .mesazh.keq { color: var(--avec-error, #e5484d); }
        .tv .mesazh.mire { color: var(--avec-success, #3daa6e); }
        .tv .menyra { display: flex; flex-direction: column; gap: 6px; margin: 14px 0 0; }
        .tv .menyra label, .tv label.kuti { flex-direction: row; align-items: center; gap: 8px; color: var(--avec-text, #f2f2f0); font-size: 14px; cursor: pointer; }
        .tv .karta > p.shenim { color: var(--avec-text-secondary, #a3a3a0); margin: 10px 0 0; line-height: 1.5; }
        .tv .karta > p.kujdes { color: var(--avec-orange, #e8683a); margin: 10px 0 0; line-height: 1.5; }
        .tv .shiriti { display: flex; gap: 14px; align-items: center; flex-wrap: wrap; padding: 8px; }
        .tv .shiriti .djathtas { margin-left: auto; display: flex; gap: 8px; align-items: center; }
        .tv .konfirmim { border-color: var(--avec-orange, #e8683a); }
        .tv .konfirmim .filtrat { margin-top: 14px; }
        .tv th.zgj, .tv td.zgj { width: 28px; }
        .tv tbody tr { cursor: pointer; }
        .tv [disabled] { opacity: .5; cursor: default; }
    </style>
</head>
<body id="trupi" runat="server">
    <form id="form1" runat="server" autocomplete="off" defaultbutton="btnKerko">
        <div class="tv">
            <h1>Ndrysho TVSH-në e artikujve</h1>
            <p class="nentitull">Kalon shumë artikuj njëherësh nga një nivel TVSH-je te një tjetër. Dokumentet e regjistruara nuk ndryshojnë.</p>
            <p class="mesazh" id="lblMesazhi" runat="server" visible="false" enableviewstate="false"></p>

            <asp:PlaceHolder ID="phFaqja" runat="server">
                <div class="karta konfirmim" id="kartaKonfirmimi" runat="server" visible="false" enableviewstate="false">
                    <h2>Konfirmoni ndryshimin</h2>
                    <p id="lblKonfirmimi" runat="server" enableviewstate="false"></p>
                    <p class="kujdes" id="lblKujdes21" runat="server" visible="false" enableviewstate="false">Norma 21% vlen nga 1 janari 2027: faturat me 21% nuk fiskalizohen para asaj date.</p>
                    <div class="filtrat">
                        <asp:Button ID="btnPo" runat="server" CssClass="btn-avec" Text="Po, ndrysho" OnClick="btnPo_Click" OnClientClick="njeHere(this);" UseSubmitBehavior="false" />
                        <asp:Button ID="btnJo" runat="server" CssClass="btn-dyte" Text="Anulo" OnClick="btnJo_Click" />
                    </div>
                </div>

                <div class="karta">
                    <div class="filtrat">
                        <label>Nga niveli <asp:DropDownList ID="cmbNga" runat="server" AutoPostBack="true" OnSelectedIndexChanged="Filtri_Ndryshoi" /></label>
                        <label>Në nivelin <asp:DropDownList ID="cmbNe" runat="server" /></label>
                        <asp:Repeater ID="rptKrijo" runat="server" OnItemCommand="rptKrijo_ItemCommand">
                            <ItemTemplate><asp:Button runat="server" CssClass="btn-dyte" Text='<%# "Krijo nivelin " + Container.DataItem + "%" %>' CommandName="krijo" CommandArgument='<%# Container.DataItem %>' /></ItemTemplate>
                        </asp:Repeater>
                    </div>
                    <div class="menyra">
                        <label><input type="radio" name="menyra" id="rbPaTvsh" runat="server" checked="true" /> Çmimi pa TVSH mbetet, ai me TVSH ndryshon</label>
                        <label><input type="radio" name="menyra" id="rbMeTvsh" runat="server" /> Çmimi me TVSH mbetet, ai pa TVSH ndryshon</label>
                    </div>
                    <p class="shenim" id="lblNdermarrja" runat="server" visible="false">Ky është edhe niveli i vetë ndërmarrjes, që marrin artikujt e rinj. Nuk ndryshohet këtu, por te Konfigurime &gt; Instrumenta &gt; Taksat.</p>
                    <p class="shenim" id="lblKlientet" runat="server" visible="false"></p>
                </div>

                <div class="karta">
                    <div class="filtrat">
                        <label>Kodi ose emri <asp:TextBox ID="txtKerko" runat="server" MaxLength="100" /></label>
                        <label>Grupimi 1 <asp:DropDownList ID="cmbGrupi1" runat="server" /></label>
                        <label id="etGrupi2" runat="server">Grupimi 2 <asp:DropDownList ID="cmbGrupi2" runat="server" /></label>
                        <label id="etGrupi3" runat="server">Grupimi 3 <asp:DropDownList ID="cmbGrupi3" runat="server" /></label>
                        <asp:Button ID="btnKerko" runat="server" CssClass="btn-dyte" Text="Kërko" OnClick="Filtri_Ndryshoi" />
                    </div>
                </div>

                <div class="karta" style="padding:6px 8px">
                    <asp:HiddenField ID="hfZgjedhur" runat="server" />
                    <div class="shiriti" id="shiriti" runat="server">
                        <label class="kuti"><input type="checkbox" id="cbTeGjithe" runat="server" /> <span id="lblTeGjithe" runat="server"></span></label>
                        <span class="zbehur" id="numriZgjedhur"></span>
                        <span class="djathtas">
                            <asp:Button ID="btnPara" runat="server" CssClass="btn-dyte btn-vogel" Text="Para" OnClick="btnPara_Click" />
                            <span class="zbehur" id="lblFaqja" runat="server"></span>
                            <asp:Button ID="btnPas" runat="server" CssClass="btn-dyte btn-vogel" Text="Pas" OnClick="btnPas_Click" />
                            <asp:Button ID="btnVazhdo" runat="server" CssClass="btn-avec" Text="Ndrysho të zgjedhurit" OnClick="btnVazhdo_Click" />
                        </span>
                    </div>
                    <asp:Repeater ID="rptArtikujt" runat="server" EnableViewState="false">
                        <HeaderTemplate><table id="tabela"><thead><tr><th class="zgj"><input type="checkbox" id="cbFaqja" title="Zgjidh faqen" /></th><th>Kodi</th><th>Emri</th><th>Grupi</th><th>Niveli tani</th><th style="text-align:right">Çmimi bazë</th></tr></thead><tbody></HeaderTemplate>
                        <ItemTemplate>
                            <tr>
                                <td class="zgj"><input type="checkbox" class="art" value="<%# Eval("IDARTIKULLI") %>" /></td>
                                <td><%# H(Eval("KODI")) %></td>
                                <td><%# H(Eval("EMRI")) %><%# Joaktiv(Container.DataItem) %></td>
                                <td><%# H(Eval("GRUPI")) %></td>
                                <td><%# Niveli(Container.DataItem) %></td>
                                <td class="nr"><%# Cmimi(Container.DataItem) %></td>
                            </tr>
                        </ItemTemplate>
                        <FooterTemplate></tbody></table></FooterTemplate>
                    </asp:Repeater>
                    <div class="bosh" id="lblBosh" runat="server">Asnjë artikull me këtë nivel për filtrat e zgjedhur.</div>
                </div>

                <div class="karta" id="kartaKthimi" runat="server">
                    <h2>Ndryshimi i fundit</h2>
                    <p id="lblFundit" runat="server"></p>
                    <asp:Button ID="btnKthe" runat="server" CssClass="btn-dyte" Text="Kthe mbrapsht ndryshimin e fundit" OnClick="btnKthe_Click"
                        OnClientClick="return confirm('Artikujt të marrin nivelin dhe çmimet që kishin para ndryshimit?');" />
                </div>
            </asp:PlaceHolder>
        </div>
    </form>
    <script>
        // zgjedhja mbahet ne hfZgjedhur (id te ndara me presje), qe te ruhet nga nje faqe te tjetra
        (function () {
            var hf = document.getElementById('hfZgjedhur'), te = document.getElementById('cbTeGjithe'), faqja = document.getElementById('cbFaqja');
            var numri = document.getElementById('numriZgjedhur'), vazhdo = document.getElementById('btnVazhdo');
            if (!hf || !te || !faqja) return;
            var art = [].slice.call(document.querySelectorAll('input.art')), zgj = {};
            hf.value.split(',').forEach(function (x) { if (x) zgj[x] = 1; });
            function shfaq() {
                var n = Object.keys(zgj).length;
                art.forEach(function (c) { c.checked = te.checked || !!zgj[c.value]; c.disabled = te.checked; });
                faqja.checked = art.length > 0 && art.every(function (c) { return c.checked; });
                faqja.disabled = te.checked;
                hf.value = Object.keys(zgj).join(',');
                numri.textContent = te.checked ? '' : n === 1 ? '1 artikull i zgjedhur' : n + ' artikuj të zgjedhur';
                vazhdo.disabled = !te.checked && n === 0;
            }
            function vendos(c, po) { if (po) zgj[c.value] = 1; else delete zgj[c.value]; }
            te.addEventListener('change', shfaq);
            faqja.addEventListener('change', function () { art.forEach(function (c) { vendos(c, faqja.checked); }); shfaq(); });
            art.forEach(function (c) { c.addEventListener('change', function () { vendos(c, c.checked); shfaq(); }); });
            document.querySelector('#tabela tbody').addEventListener('click', function (e) {
                if (e.target.tagName === 'INPUT') return;
                var c = e.target.closest('tr').querySelector('input.art');
                if (!c.disabled) { vendos(c, !c.checked); shfaq(); }
            });
            shfaq();
        })();
        function njeHere(b) { setTimeout(function () { b.disabled = true; b.value = 'Po ndryshohet...'; }, 0); }
    </script>
</body>
</html>
