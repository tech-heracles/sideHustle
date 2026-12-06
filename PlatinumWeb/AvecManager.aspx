<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AvecManager.aspx.cs" Inherits="PlatinumWeb.AvecManager" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title>AVEC OPERATIONS</title>
    <meta name="viewport" content="width=device-width,initial-scale=1.0" />
    <link href="css/font-awesome-4.3.0/css/font-awesome.min.css" rel="stylesheet" />
    <style>
        html, body, form { height: 100%; margin: 0; overflow: hidden; }
        .manager { display: flex; flex-direction: column; height: 100%; }
        .manager-krye { display: flex; align-items: center; justify-content: space-between; gap: 12px; padding: 8px 16px;
            background: var(--avec-surface, #1a1a1a); border-bottom: 1px solid var(--avec-border, #383838); font-size: 13px; }
        .manager-krye .titulli { font-weight: 600; color: var(--avec-text, #f2f2f0); }
        .manager-krye .titulli span { color: var(--avec-text-secondary, #a3a3a0); font-weight: 400; margin-left: 8px; }
        .gabim { flex: 1; display: flex; flex-direction: column; align-items: center; justify-content: center; gap: 6px;
            color: var(--avec-text-secondary, #a3a3a0); font-size: 14px; text-align: center; padding: 24px; }
        .gabim .fa { color: var(--avec-orange, #e8683a); font-size: 28px; }
        .gabim h2 { margin: 6px 0 0; font-size: 18px; font-weight: 600; color: var(--avec-text, #f2f2f0); }
        .gabim p { max-width: 620px; line-height: 1.6; margin: 0; }
        .pos-zgjedhja { display: inline-flex; align-items: center; gap: 8px; color: var(--avec-text-secondary, #a3a3a0); }
        .pos-zgjedhja select { background: var(--avec-surface-high, #232323); color: var(--avec-text, #f2f2f0); border: 1px solid var(--avec-border, #383838);
            border-radius: 6px; padding: 4px 8px; font-size: 13px; }
        .manager iframe { flex: 1; width: 100%; border: 0; background: #121212; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="manager">
            <div class="manager-krye">
                <div class="titulli">AVEC OPERATIONS<span id="lblFaqja" runat="server"></span></div>
                <asp:Literal ID="litKompanite" runat="server" />
            </div>
            <div id="divGabim" runat="server" visible="false" class="gabim">
                <i class="fa fa-exclamation-triangle"></i>
                <h2 id="lblGabimTitull" runat="server">Faqja nuk u hap</h2>
                <p id="lblGabim" runat="server">Faqja e POS-it nuk u hap dot tani. Provoni përsëri pas pak; nëse vazhdon, kontaktoni AVEC.</p>
            </div>
            <iframe id="frmManager" runat="server" title="AVEC OPERATIONS" allow="clipboard-read; clipboard-write"></iframe>
        </div>
    </form>
</body>
</html>
