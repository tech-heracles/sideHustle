<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AvecManager.aspx.cs" Inherits="PlatinumWeb.AvecManager" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title>Avec Manager</title>
    <meta name="viewport" content="width=device-width,initial-scale=1.0" />
    <style>
        html, body, form { height: 100%; margin: 0; overflow: hidden; }
        .manager { display: flex; flex-direction: column; height: 100%; }
        .manager-krye { display: flex; align-items: center; justify-content: space-between; gap: 12px; padding: 8px 16px;
            background: var(--avec-surface, #1a1a1a); border-bottom: 1px solid var(--avec-border, #383838); font-size: 13px; }
        .manager-krye .titulli { font-weight: 600; color: var(--avec-text, #f2f2f0); }
        .manager-krye .titulli span { color: var(--avec-text-secondary, #a3a3a0); font-weight: 400; margin-left: 8px; }
        .manager-krye a { color: var(--avec-orange, #e8683a); text-decoration: none; font-weight: 600; }
        .manager-krye a:hover { text-decoration: underline; }
        .manager iframe { flex: 1; width: 100%; border: 0; background: #121212; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="manager">
            <div class="manager-krye">
                <div class="titulli">Avec Manager<span id="lblFaqja" runat="server"></span></div>
                <a id="lnkDritare" runat="server" target="_blank" rel="noopener">Hap në dritare të re ↗</a>
            </div>
            <iframe id="frmManager" runat="server" title="Avec Manager" allow="clipboard-read; clipboard-write"></iframe>
        </div>
    </form>
</body>
</html>
