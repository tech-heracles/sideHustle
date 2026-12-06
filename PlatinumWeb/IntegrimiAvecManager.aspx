<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="IntegrimiAvecManager.aspx.cs" Inherits="PlatinumWeb.IntegrimiAvecManager" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title>Sinkronizimi i të dhënave</title>
    <link href="css/font-awesome-4.3.0/css/font-awesome.min.css" rel="stylesheet" />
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
        /* pa qasje: ndermarrje tjeter nga ajo e POS-it */
        .integrimi .paqasje { text-align: center; padding: 36px 28px; }
        .integrimi .paqasje .fa { color: var(--avec-orange, #e8683a); font-size: 30px; }
        .integrimi .paqasje h2 { font-size: 18px; margin: 12px 0 8px; }
        .integrimi .paqasje p { color: var(--avec-text-secondary, #a3a3a0); line-height: 1.6; margin: 0 auto; max-width: 580px; }

        /* shpjegimi (si reklama e AVEC OPERATIONS) */
        .shpjegimi { max-width: 980px; margin: 8px auto 48px; padding: 0 16px; color: var(--avec-text, #f2f2f0); font-size: 14px; }
        .shpjegimi .koka { position: relative; text-align: center; padding: 36px 0 8px; }
        .shpjegimi .koka::before { content: ""; position: absolute; inset: 0 0 auto; height: 260px; z-index: 0; pointer-events: none;
            background: radial-gradient(ellipse at 50% 0%, rgba(232, 104, 58, .22), transparent 65%); }
        .shpjegimi .koka > * { position: relative; z-index: 1; }
        .shpjegimi .etiketa { display: inline-flex; align-items: center; gap: 8px; padding: 6px 14px; border-radius: 999px; border: 1px solid rgba(232, 104, 58, .45);
            background: rgba(232, 104, 58, .14); color: #f2945f; font-size: 12px; font-weight: 600; letter-spacing: .08em; text-transform: uppercase; }
        .shpjegimi h2 { font-size: clamp(24px, 3vw, 32px); line-height: 1.15; margin: 16px auto 10px; max-width: 760px; font-weight: 800; letter-spacing: -.01em; }
        .shpjegimi h2 em { font-style: normal; background: linear-gradient(90deg, #e8683a, #f2945f); -webkit-background-clip: text; background-clip: text; color: transparent; }
        .shpjegimi .koka p { color: var(--avec-text-secondary, #a3a3a0); font-size: 15px; line-height: 1.6; max-width: 680px; margin: 0 auto; }
        .shpjegimi .mbititull { color: #f2945f; font-weight: 700; font-size: 12px; letter-spacing: .1em; text-transform: uppercase; margin: 40px 0 12px; }
        .shpjegimi .entitetet-pos { display: grid; grid-template-columns: repeat(auto-fill, minmax(280px, 1fr)); gap: 12px; }
        .shpjegimi .kartela { background: var(--avec-surface, #171717); border: 1px solid var(--avec-border, #2c2c2c); border-radius: 14px; padding: 18px; }
        .shpjegimi .kartela .fa { width: 34px; height: 34px; border-radius: 10px; display: inline-flex; align-items: center; justify-content: center;
            background: rgba(232, 104, 58, .14); color: #e8683a; font-size: 16px; }
        .shpjegimi .kartela h3 { margin: 10px 0 8px; font-size: 15.5px; }
        .shpjegimi .kartela p { margin: 0 0 6px; color: var(--avec-text-secondary, #a3a3a0); font-size: 13.5px; line-height: 1.55; }
        .shpjegimi .kartela p b { color: var(--avec-text, #f2f2f0); font-weight: 600; }
        .shpjegimi .rruga { display: inline-block; padding: 1px 7px; border-radius: 6px; border: 1px solid var(--avec-border, #2c2c2c); font-size: 12.5px; color: var(--avec-text, #f2f2f0); white-space: nowrap; }
        .shpjegimi .rrjedha { display: grid; grid-template-columns: 1fr auto 1fr auto 1fr; gap: 12px; align-items: stretch; }
        .shpjegimi .hapi { background: var(--avec-surface, #171717); border: 1px solid var(--avec-border, #2c2c2c); border-radius: 14px; padding: 18px; }
        .shpjegimi .hapi > b { display: inline-flex; width: 26px; height: 26px; border-radius: 50%; align-items: center; justify-content: center; background: #e8683a; color: #1a1208; font-size: 13px; }
        .shpjegimi .hapi h3 { margin: 10px 0 6px; font-size: 15px; }
        .shpjegimi .hapi p { margin: 0; color: var(--avec-text-secondary, #a3a3a0); font-size: 13.5px; line-height: 1.55; }
        .shpjegimi .shigjeta { display: flex; align-items: center; color: #e8683a; font-size: 20px; }
        .shpjegimi .lista { list-style: none; padding: 0; margin: 0; display: grid; gap: 10px; }
        .shpjegimi .lista li { display: flex; gap: 12px; align-items: flex-start; font-size: 14px; line-height: 1.5; }
        .shpjegimi .lista li .fa { flex: none; width: 28px; height: 28px; border-radius: 8px; display: inline-flex; align-items: center; justify-content: center;
            background: rgba(232, 104, 58, .14); color: #e8683a; font-size: 13px; margin-top: -2px; }
        .shpjegimi .lista li small { display: block; color: var(--avec-text-secondary, #a3a3a0); font-size: 13px; }
        .shpjegimi .shembull { margin-top: 14px; background: var(--avec-surface, #171717); border: 1px dashed #4a4a4a; border-radius: 14px; padding: 16px 18px; color: var(--avec-text-secondary, #a3a3a0); line-height: 1.6; }
        .shpjegimi .shembull b { color: var(--avec-text, #f2f2f0); }
        @media (max-width: 760px) { .shpjegimi .rrjedha { grid-template-columns: 1fr; } .shpjegimi .shigjeta { justify-content: center; transform: rotate(90deg); } }
        .integrimi .pos-kompanite:empty { display: none; }
        .integrimi .pos-kompanite { margin: -8px 0 16px; }
        .integrimi .pos-zgjedhja { display: inline-flex; align-items: center; gap: 8px; color: var(--avec-text-secondary, #a3a3a0); }
        .integrimi .pos-zgjedhja select { background: var(--avec-surface-high, #232323); color: var(--avec-text, #f2f2f0); border: 1px solid var(--avec-border, #383838);
            border-radius: 6px; padding: 5px 8px; font-size: 13px; }
        .integrimi .shenim a { color: var(--avec-orange, #e8683a); }
    </style>
</head>
<body id="trupi" runat="server">
    <form id="form1" runat="server">
        <asp:PlaceHolder ID="phPaQasje" runat="server" Visible="false">
            <div class="integrimi">
                <div class="karta paqasje">
                    <i class="fa fa-lock"></i>
                    <h2 id="lblPaQasjeTitull" runat="server"></h2>
                    <p id="lblPaQasje" runat="server"></p>
                </div>
            </div>
        </asp:PlaceHolder>
        <asp:PlaceHolder ID="phFaqja" runat="server">
        <div class="integrimi">
            <h1>Sinkronizimi i të dhënave</h1>
            <p class="nentitull">Artikujt, klientët, magazinat, kategoritë dhe grupet e kësaj ndërmarrjeje dërgohen në AVEC POS pas çdo ndryshimi.</p>
            <div class="pos-kompanite"><asp:Literal ID="litKompanite" runat="server" /></div>

            <div class="karta">
                <span id="lblGjendja" runat="server" class="gjendja g-jo">Jo aktiv</span>
                <asp:PlaceHolder ID="phJoAktiv" runat="server">
                    <p class="shenim" style="margin-top:14px" id="lblJoAktiv" runat="server"></p>
                </asp:PlaceHolder>
                <asp:PlaceHolder ID="phAktiv" runat="server" Visible="false">
                    <dl>
                        <dt>Kompania në POS</dt><dd id="lblKompania" runat="server"></dd>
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
                            OnClick="btnSyncPlote_Click" OnClientClick="return confirm('Të krahasohen të gjitha të dhënat me ato në POS?');" />
                        <span class="shenim" id="lblVeprimi" runat="server">Krahason të gjitha të dhënat me ato të dërguara dhe dërgon vetëm ndryshimet, plus fshirjet e atyre që nuk ekzistojnë më këtu.</span>
                    </div>
                </div>
            </asp:PlaceHolder>
        </div>
        <div class="shpjegimi">
            <div class="koka">
                <span class="etiketa"><i class="fa fa-exchange"></i> Si lidhet Accounting me POS-in</span>
                <h2>Çdo gjë që ndryshoni këtu, <em>shfaqet vetë në arkë</em></h2>
                <p>Të dhënat bazë mbahen vetëm në AVEC Accounting. Pas çdo ruajtjeje ato dërgohen në AVEC POS brenda pak sekondash, dhe arkat i marrin herën tjetër që lidhen. Në POS këto të dhëna vetëm lexohen: çdo ndryshim bëhet këtu.</p>
            </div>

            <div class="mbititull">Çfarë shkon në POS dhe ku ndryshohet</div>
            <div class="entitetet-pos">
                <div class="kartela">
                    <i class="fa fa-folder-open"></i>
                    <h3>Grupet</h3>
                    <p><b>Në POS:</b> butonat e mëdhenj në krye të ekranit të shitjes. Çdo njësi biznesi mund të shfaqë vetëm disa grupe.</p>
                    <p><b>Në Accounting:</b> <span class="rruga">Grupet e artikujve</span>, pastaj te kartela e artikullit fusha <span class="rruga">Kodifikimi 2</span>. Artikujt pa të dalin te "PA GRUPIM".</p>
                </div>
                <div class="kartela">
                    <i class="fa fa-tags"></i>
                    <h3>Kategoritë</h3>
                    <p><b>Në POS:</b> nënndarjet brenda një grupi. Një kategori shfaqet te çdo grup ku ka artikuj.</p>
                    <p><b>Në Accounting:</b> te kartela e artikullit fusha <span class="rruga">Kodifikimi 1</span>. Artikujt pa të dalin te "PA KATEGORI".</p>
                </div>
                <div class="kartela">
                    <i class="fa fa-cube"></i>
                    <h3>Artikujt</h3>
                    <p><b>Në POS:</b> pllakat e shitjes me emrin, çmimin, barkodin dhe TVSH-në për fiskalizim. Artikujt jo aktivë nuk shiten.</p>
                    <p><b>Në Accounting:</b> <span class="rruga">Artikujt</span>: kodi, përshkrimi, <span class="rruga">Aktiv</span>, <span class="rruga">Nivel TVSH-je</span>, barkodet dhe skeda <span class="rruga">Cmimet</span>.</p>
                </div>
                <div class="kartela">
                    <i class="fa fa-users"></i>
                    <h3>Klientët</h3>
                    <p><b>Në POS:</b> lista e klientëve në faturë. Klienti sjell me vete nivelin e tij të çmimit.</p>
                    <p><b>Në Accounting:</b> <span class="rruga">Klientët</span>: vetëm klientët aktivë, me fushën <span class="rruga">Nivel Cmimi</span>. Furnitorët nuk dërgohen.</p>
                </div>
                <div class="kartela">
                    <i class="fa fa-building"></i>
                    <h3>Magazinat</h3>
                    <p><b>Në POS:</b> magazina nga e cila shiten mallrat. Çdo njësi biznesi ka magazinën e vet të paracaktuar.</p>
                    <p><b>Në Accounting:</b> <span class="rruga">Njesi administrative</span> &rsaquo; <span class="rruga">Magazinat</span>: vetëm ato aktive.</p>
                </div>
                <div class="kartela">
                    <i class="fa fa-sliders"></i>
                    <h3>Niveli i çmimit</h3>
                    <p><b>Në POS:</b> nuk shfaqet si listë më vete. Ai vendos se cili çmim del kur zgjidhet një klient.</p>
                    <p><b>Në Accounting:</b> <span class="rruga">Çmimet</span> &rsaquo; <span class="rruga">Nivel Çmimi</span>. POS-i i lidh me kodin e nivelit, prandaj mos e ndryshoni kodin pasi të keni çmime.</p>
                </div>
            </div>

            <div class="mbititull">Nivelet e çmimeve: cili çmim del në arkë</div>
            <div class="rrjedha">
                <div class="hapi">
                    <b>1</b>
                    <h3>Niveli i klientit të zgjedhur</h3>
                    <p>Kur arkëtari zgjedh një klient, artikulli shitet me çmimin e nivelit të këtij klienti, nëse ky çmim është më i madh se 0.</p>
                </div>
                <div class="shigjeta"><i class="fa fa-arrow-right"></i></div>
                <div class="hapi">
                    <b>2</b>
                    <h3>Çmimi bazë</h3>
                    <p>Nëse jo, merret çmimi bazë i artikullit, nëse është më i madh se 0. Çmimi bazë është çmimi i nivelit me kod <b>1</b>.</p>
                </div>
                <div class="shigjeta"><i class="fa fa-arrow-right"></i></div>
                <div class="hapi">
                    <b>3</b>
                    <h3>Niveli i klientit të paracaktuar</h3>
                    <p>Nëse as ky s'ka, merret çmimi i nivelit të klientit të paracaktuar të njësisë së biznesit (AVEC OPERATIONS &rsaquo; Njësitë e biznesit), nëse është më i madh se 0.</p>
                </div>
            </div>

            <div class="mbititull">Mirë të dihet për çmimet</div>
            <ul class="lista">
                <li><i class="fa fa-money"></i><span>Në arkë çmimet dalin me TVSH.<small>Çmimet e Accounting janë pa TVSH, prandaj u shtohet TVSH-ja e artikullit. Nivelet e shënuara "me TVSH" dërgohen ashtu siç janë.</small></span></li>
                <li><i class="fa fa-calendar"></i><span>Shkojnë vetëm çmimet aktive që vlejnë sot.<small>Një çmim është unik për artikullin, nivelin, sasinë minimale dhe periudhën (data e fillimit dhe e mbarimit). Kur sot vlejnë disa çmime për të njëjtin artikull, nivel dhe sasi, merret ai me datën e fillimit më të re. Çmimet rifreskohen vetë një herë në ditë, që ato me data të hyjnë ose të dalin në kohë.</small></span></li>
                <li><i class="fa fa-cubes"></i><span>Një nivel mund të ketë çmime sipas sasisë.<small>Në kartelën e çmimit, fusha "sasia minimale" vendos nga sa copë vlen çmimi. P.sh. sasia 0 &rarr; 200 lekë dhe sasia 2 &rarr; 180 lekë: kur shiten 1 copë del 200 lekë, kur shiten 2 ose më shumë del 180 lekë copa.</small></span></li>
                <li><i class="fa fa-ban"></i><span>Çmimi 0 nuk llogaritet.<small>Vlen vetëm çmimi për njësinë kryesore të artikullit. Nëse një nivel ka çmim 0, POS-i kalon te hapi tjetër i rradhës më sipër.</small></span></li>
            </ul>
            <div class="shembull">
                <b>Shembull:</b> artikulli "Kafe" ka 100 lekë në nivelin 1 (çmimi bazë) dhe 80 lekë në nivelin 2. Klienti "Hotel Arbëri" ka nivelin 2.
                Kur arkëtari zgjedh "Hotel Arbëri", kafja del <b>80 lekë</b>. Për çdo klient tjetër, ose pa klient, del çmimi bazë <b>100 lekë</b>.
                Vetëm nëse artikulli s'ka çmim bazë, merret niveli i klientit të paracaktuar të njësisë.
            </div>
        </div>
        </asp:PlaceHolder>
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
