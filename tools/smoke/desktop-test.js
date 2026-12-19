// AVEC Desktop check: connects to the WebView2 inside Avec.exe (started with
// WEBVIEW2_ADDITIONAL_BROWSER_ARGUMENTS=--remote-debugging-port=9333), logs in and opens
// Kryefaqja, a list (Artikuj), a form and a report (DevExpress viewer). Writes screenshots + raport.txt.
// usage: node desktop-test.js <outDir> [cdpPort | http://iis-base/]   (a URL = same check in headless Chromium, as a baseline)
'use strict';
const fs = require('fs');
const path = require('path');
const { chromium } = require('playwright-core');

const out = process.argv[2] || path.join(__dirname, 'results', 'desktop');
const arg = process.argv[3] || '9333';
const iisBase = /^https?:/.test(arg) ? (arg.endsWith('/') ? arg : arg + '/') : null;
const cdp = 'http://127.0.0.1:' + arg;
const local = JSON.parse(fs.readFileSync(path.join(__dirname, 'smoke.local.json'), 'utf8'));
const company = local.company || 'DRAFT', user = local.user || 'konfig', password = local.password;
fs.mkdirSync(out, { recursive: true });
const log = [];
function say(s) { console.log(s); log.push(s); }
const sleep = ms => new Promise(r => setTimeout(r, ms));
const ERROR_TEXT = /Global Page Error|Server Error in '|Runtime Error|Object reference not set|Stack Trace:|Invalid (column|object) name|Could not find stored procedure|Timeout expired|HTTP Error \d{3}/i;

(async () => {
  const browser = iisBase ? await chromium.launch() : await chromium.connectOverCDP(cdp);
  const ctx = iisBase ? await browser.newContext({ viewport: { width: 1600, height: 1000 } }) : browser.contexts()[0];
  const page = iisBase ? await ctx.newPage() : (ctx.pages().find(p => /localhost:\d+/.test(p.url())) || ctx.pages()[0]);
  if (iisBase) await page.goto(iisBase, { waitUntil: 'networkidle' });
  say((iisBase ? 'Chromium (IIS baseline): ' : 'WebView2 page: ') + page.url());
  const base = new URL(page.url()).origin + '/';
  const http = [], jserr = [], dx = [];
  page.on('response', r => { if (/DXXRDV|DXXRD\.axd|DXR\.axd|DXQB|DXXCD/i.test(r.url())) dx.push(r.status() + ' ' + r.url().replace(/^https?:\/\/[^/]+/, '').slice(0, 80)); });
  page.on('response', r => { if (r.status() >= 500) http.push(r.status() + ' ' + r.url()); });
  page.on('pageerror', e => jserr.push(e.message.split('\n')[0]));
  page.on('console', m => { if (m.type() === 'error' && !/Permissions policy violation: unload/.test(m.text())) jserr.push('console: ' + m.text().slice(0, 200)); });

  // login
  let t0 = Date.now();
  if (!/FaqeKryesore/i.test(page.url())) {
    if (!/Prezantohu/i.test(page.url())) await page.goto(base, { waitUntil: 'networkidle' });
    await page.waitForFunction(() => window.cmbServerat && window.loginButton && window.txtUserName, null, { timeout: 60000 });
    await page.evaluate(c => { const it = cmbServerat.FindItemByText(c); if (!it) throw new Error('company not found: ' + c); cmbServerat.SetSelectedItem(it); }, company);
    await page.fill('#Login1_UserName_I', user);
    await page.fill('#Login1_Password_I', password);
    await page.evaluate(() => loginButton.DoClick());
    await page.waitForURL(u => /FaqeKryesore/i.test(u.toString()), { timeout: 180000 });
  }
  await page.waitForLoadState('load');
  await page.waitForFunction(() => window.splitter && (window.menu || window.avecMenuTeDhena), null, { timeout: 120000 });
  say(`LOGIN OK (${company}/${user}) -> Kryefaqja in ${Date.now() - t0} ms`);
  await sleep(1500);
  const broken = await page.evaluate(() => [...document.images].filter(i => i.src && i.complete && !i.naturalWidth).map(i => i.src));
  say('broken images on Kryefaqja: ' + (broken.length ? broken.join(', ') : 'none'));
  await page.screenshot({ path: path.join(out, '01-kryefaqja.png'), timeout: 60000 }).catch(e => say('01: screenshot ' + e.message.split('\n')[0]));

  const menu = await page.evaluate(() => {
    const out = [];
    const walk = (nodes, t) => (nodes || []).forEach(n => { const tt = t.concat(n.t); if (n.c && n.c.length) walk(n.c, tt); else if (n.n) out.push({ url: n.n, title: tt.filter(Boolean).join(' > ') }); });
    const d = window.avecMenuTeDhena || {};
    (d.navbar || []).forEach(g => walk(g.c, [g.t])); walk(d.menu, []);
    return out;
  });
  say('menu items: ' + menu.length);
  fs.writeFileSync(path.join(out, 'menu.txt'), menu.map(m => m.url + '\t' + m.title).join('\r\n'));
  const pick = re => menu.find(m => re.test(m.url) || re.test(m.title));
  const targets = [
    ['02-lista-artikuj', pick(/^Shto_Artikull\.aspx\?llojiart=afatshkurter/i)],
    ['03-lista-shitje', pick(/^RegjistrimDokumentash\.aspx\?shitje_blerje=shitje$/i)],
    ['04-formular-shitje', pick(/^Shto_RegjistrimDokumentash\.aspx\?shitje_blerje=shitje&shtim_modifikim=shtim/i)],
    ['05-formular-klient', pick(/^Shto_KlientFurnitor\.aspx\?kf=klient/i)],
    ['06-raport', pick(/^Raportet\.aspx\?idmod=7$/i)],
  ];

  async function open(name, item) {
    if (!item) { say(`${name}: NOT FOUND in menu`); return; }
    const before = http.length, beforeJs = jserr.length;
    const frameName = 'paneKryesor';
    const t = Date.now();
    await page.evaluate(u => { const p = splitter.GetPaneByName('paneKryesor'); p.SetContentUrl(u); p.RefreshContentUrl(); }, item.url);
    await sleep(500);
    let frame;
    for (let i = 0; i < 240; i++) {
      frame = page.frames().find(f => f !== page.mainFrame() && f.url().includes(item.url.split('?')[0]));
      if (frame) break; await sleep(250);
    }
    if (!frame) { say(`${name}: ${item.url} FRAME NOT LOADED`); return; }
    await frame.waitForLoadState('load', { timeout: 180000 }).catch(() => {});
    const ms = Date.now() - t;
    await page.waitForLoadState('networkidle', { timeout: 60000 }).catch(() => {});
    const txt = await frame.evaluate(() => document.body ? document.body.innerText.slice(0, 20000) : '').catch(() => '');
    const err = (txt.match(ERROR_TEXT) || [])[0];
    let extra = '';
    if (name.includes('raport')) {
      const rap = await frame.evaluate(() => {
        const l = JSON.parse(hfState.Get('listaRap')); const it = l.find(r => /bilanc|verifik|ditar|plan/i.test(JSON.stringify(r))) || l[0];
        const id = it.IDRAPORTI ?? it.IdRaporti ?? it.idRaporti; const em = it.EMRI ?? it.Emri ?? it.EMERTIMI ?? Object.values(it).find(v => typeof v === 'string');
        hapraportin(id, em); return id + ' ' + em;
      });
      const tr = Date.now();
      let rf;
      for (let i = 0; i < 240 && !rf; i++) { await sleep(250); rf = page.frames().find(f => /Raporti\.aspx/i.test(f.url())); }
      if (rf) await rf.waitForLoadState('load', { timeout: 180000 }).catch(() => {});
      await page.waitForLoadState('networkidle', { timeout: 120000 }).catch(() => {});
      // the filter screen comes first: "Shiko" (menu_click -> hapRaportin) builds the report in the DevExpress viewer
      const dx0 = dx.length;
      if (rf) await rf.waitForFunction(() => typeof hapRaportin === 'function' && window.ASPxCallbackPanel1, null, { timeout: 120000 }).catch(() => {});
      if (rf) await rf.evaluate(() => hapRaportin()).catch(e => say('hapRaportin: ' + e.message));
      for (let i = 0; i < 480; i++) {
        await sleep(250);
        const ok = rf && await rf.evaluate(() => !!document.querySelector('.dxrd-report-preview-content .dxrd-report-page, .dxrdp-surface img, .dxrd-report-preview img, .dxrd-preview-page img, [class*=preview-page] img')).catch(() => false);
        if (ok) break;
      }
      await sleep(1500);
      extra += ` DX requests: ${dx.length - dx0} (${[...new Set(dx.slice(dx0).map(x => x.split(' ')[0]))].join('/')})`;
      const rtxt = rf ? await rf.evaluate(() => document.body.innerText.slice(0, 20000)).catch(() => '') : '';
      const rerr = (rtxt.match(ERROR_TEXT) || [])[0]; if (rerr) extra += ' REPORT ERROR: ' + rerr;
      extra += ` report "${rap}" in ${Date.now() - tr} ms`;
      // run the first report if this is a report list, then wait for a DevExpress viewer
      const viewer = async () => page.frames().some(f => /DXXRDV|DXR\.axd|dxrd|ReportViewer/i.test(f.url())) ||
        (await Promise.all(page.frames().map(f => f.evaluate(() => !!document.querySelector('.dxrd-preview, .dxxrdp, [class*=dxrd], table[id*=ReportViewer], .dxr-control, [id*=ReportViewer]')).catch(() => false)))).some(Boolean);
      extra += ' viewer=' + (await viewer());
    }
    await sleep(1000);
    await page.screenshot({ path: path.join(out, name + '.png'), timeout: 60000 }).catch(e => say(name + ': screenshot ' + e.message.split('\n')[0]));
    const newHttp = http.slice(before), newJs = jserr.slice(beforeJs);
    say(`${name}: ${item.title} [${item.url}] load ${ms} ms${extra}${err ? ' ERROR TEXT: ' + err : ''}${newHttp.length ? ' HTTP5xx: ' + newHttp.join(', ') : ''}${newJs.length ? ' JS: ' + newJs.slice(0, 3).join(' | ') : ''}`);
  }
  for (const [n, it] of targets) {
    try { await open(n, it); } catch (e) { say(`${n}: EXCEPTION ${e.message.split('\n')[0]}`); }
  }
  say(`TOTAL HTTP 5xx: ${http.length}, JS errors: ${jserr.length}`);
  if (jserr.length) say('JS errors: ' + [...new Set(jserr)].slice(0, 10).join(' || '));
  fs.writeFileSync(path.join(out, 'playwright-log.txt'), log.join('\r\n'));
  await browser.close().catch(() => {});
})().catch(e => { say('FATAL ' + e.stack); fs.writeFileSync(path.join(out, 'playwright-log.txt'), log.join('\r\n')); process.exit(1); });
