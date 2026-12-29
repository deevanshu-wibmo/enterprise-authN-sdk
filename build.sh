#!/bin/bash
# Wibmo App — sectioned build script
# Usage: bash build.sh

set -e
OUT=wibmo-app
rm -rf "$OUT"
mkdir -p "$OUT"
cd "$OUT"

# ============================================================
# shared.css
# ============================================================
cat > shared.css << 'EOCSS'
:root{
  --ink:#0d151c; --ink-2:#33404d; --muted:#61707e;
  --line:#e4e9ee; --soft:#f5f8f9; --paper:#fff;
  --accent:#00AB88; --accent-ink:#006f5a; --accent-soft:#e6f7f3;
  --sidebar-w:280px;
}
*{box-sizing:border-box;margin:0;padding:0}
html{-webkit-text-size-adjust:100%;scroll-behavior:smooth}
body{
  background:var(--paper);color:var(--ink);
  font-family:"Inter",system-ui,-apple-system,"Segoe UI",Roboto,sans-serif;
  font-size:19px;line-height:1.6;-webkit-font-smoothing:antialiased;
}
a{color:var(--accent-ink);text-decoration:none;border-bottom:1px solid rgba(0,111,90,.25)}
a:hover{border-bottom-color:var(--accent-ink)}

.sidebar{
  position:fixed;top:0;left:0;width:var(--sidebar-w);height:100vh;
  overflow-y:auto;background:var(--soft);border-right:1px solid var(--line);
  padding:40px 0 32px;z-index:100;
}
.brand{display:block;padding:0 28px 28px;border:0;color:var(--ink)}
.brand-kicker{
  display:block;font-size:11px;letter-spacing:.18em;text-transform:uppercase;
  color:var(--muted);font-weight:600;margin-bottom:6px;
}
.brand-name{font-size:20px;font-weight:700;letter-spacing:-.02em}
.nav-list{list-style:none;padding:0;margin:0}
.nav-list li{margin:0}
.nav-list a{
  display:flex;gap:10px;align-items:baseline;padding:10px 28px;
  border:0;color:var(--muted);font-size:14.5px;line-height:1.4;
  font-weight:500;border-left:3px solid transparent;
  transition:background .15s,color .15s;
}
.nav-list a .n{font-size:11px;letter-spacing:.08em;color:var(--muted);font-weight:600;min-width:20px}
.nav-list a:hover{color:var(--ink);background:rgba(0,171,136,.06)}
.nav-list a.active{color:var(--accent-ink);background:var(--accent-soft);border-left-color:var(--accent)}
.nav-list a.active .n{color:var(--accent-ink)}
.nav-foot{
  margin-top:36px;padding:22px 28px 0;border-top:1px solid var(--line);
  font-size:11px;letter-spacing:.14em;text-transform:uppercase;
  color:var(--muted);line-height:1.7;
}

.main{margin-left:var(--sidebar-w)}
.wrap{max-width:1080px;margin:0 auto;padding:0 64px}

.page-hero{padding:120px 0 64px;border-bottom:1px solid var(--line)}
.page-kicker{font-size:12px;letter-spacing:.18em;text-transform:uppercase;color:var(--accent-ink);font-weight:600;margin-bottom:20px}
.page-hero h1{font-size:clamp(40px,5.4vw,72px);line-height:1.02;letter-spacing:-.035em;font-weight:700;max-width:18ch;margin-bottom:28px}
.page-lead{font-size:22px;line-height:1.5;color:var(--ink-2);max-width:62ch;font-weight:400}

.section-body{padding:72px 0}
.section-body + .section-body{border-top:1px solid var(--line)}
.block-title{font-size:13px;letter-spacing:.16em;text-transform:uppercase;color:var(--muted);font-weight:600;margin-bottom:20px}
h2.sub{font-size:clamp(28px,3.2vw,40px);line-height:1.15;letter-spacing:-.02em;font-weight:600;margin-bottom:24px;max-width:26ch}
h3.sub{font-size:22px;font-weight:600;letter-spacing:-.012em;line-height:1.3;margin-bottom:12px}
p{max-width:68ch;margin-bottom:20px;color:var(--ink-2)}
p:last-child{margin-bottom:0}
p strong{color:var(--ink);font-weight:600}

.pull{
  font-size:clamp(24px,2.8vw,34px);line-height:1.3;
  letter-spacing:-.02em;font-weight:500;color:var(--ink);
  border-left:3px solid var(--accent);padding:8px 0 8px 36px;
  margin:44px 0;max-width:38ch;
}

.stat-row{display:grid;grid-template-columns:repeat(auto-fit,minmax(200px,1fr));gap:28px;margin:40px 0}
.stat{border-top:2px solid var(--accent);padding-top:18px}
.stat-num{display:block;font-size:clamp(32px,3.6vw,44px);font-weight:700;letter-spacing:-.03em;line-height:1;margin-bottom:8px}
.stat-lbl{font-size:14px;line-height:1.5;color:var(--muted)}

.cards{display:grid;gap:20px;margin:32px 0}
.cards.g2{grid-template-columns:repeat(2,1fr)}
.cards.g3{grid-template-columns:repeat(3,1fr)}
.card{background:#fff;border:1px solid var(--line);border-radius:16px;padding:32px}
.card.soft{background:var(--soft);border-color:transparent}
.card .num{font-size:12px;letter-spacing:.14em;font-weight:600;color:var(--accent-ink);margin-bottom:12px;display:block}
.card h4{font-size:19px;font-weight:600;letter-spacing:-.01em;line-height:1.35;margin-bottom:10px}
.card p{font-size:16px;line-height:1.6;color:var(--ink-2);margin:0}

.steps{list-style:none;margin:32px 0;padding:0;counter-reset:s}
.steps li{
  counter-increment:s;position:relative;padding-left:52px;
  margin-bottom:28px;padding-bottom:28px;border-bottom:1px solid var(--line);
}
.steps li:last-child{border-bottom:0;padding-bottom:0;margin-bottom:0}
.steps li::before{
  content:counter(s,decimal-leading-zero);position:absolute;left:0;top:2px;
  font-size:13px;font-weight:600;color:var(--accent-ink);letter-spacing:.06em;
}
.steps strong{display:block;font-size:20px;font-weight:600;letter-spacing:-.01em;margin-bottom:6px;color:var(--ink)}
.steps p{font-size:17px;line-height:1.55;margin:0}

.flow{display:flex;align-items:stretch;gap:0;margin:36px 0;overflow-x:auto;padding-bottom:8px}
.flow-step{flex:1;min-width:150px;padding:20px 18px;border:1px solid var(--line);border-radius:12px;background:#fff;position:relative}
.flow-step + .flow-step{margin-left:14px}
.flow-step + .flow-step::before{
  content:"→";position:absolute;left:-16px;top:50%;transform:translateY(-50%);
  color:var(--accent);font-size:18px;font-weight:600;
}
.flow-step .fn{font-size:11px;letter-spacing:.12em;font-weight:600;color:var(--accent-ink);margin-bottom:8px;display:block}
.flow-step strong{display:block;font-size:15px;font-weight:600;line-height:1.35;margin-bottom:6px}
.flow-step span{font-size:13px;line-height:1.5;color:var(--muted);display:block}

.callout{background:var(--accent-soft);border-left:3px solid var(--accent);border-radius:0 14px 14px 0;padding:28px 34px;margin:36px 0;max-width:76ch}
.callout .label{display:block;font-size:11px;letter-spacing:.16em;text-transform:uppercase;font-weight:600;color:var(--accent-ink);margin-bottom:10px}
.callout p{font-size:18px;margin:0;color:var(--ink)}
.callout p + p{margin-top:10px}

.table-wrap{margin:32px 0;overflow-x:auto}
table{width:100%;border-collapse:collapse;font-size:16px}
th{text-align:left;font-size:11px;letter-spacing:.14em;text-transform:uppercase;color:var(--muted);font-weight:600;padding:0 14px 12px 0;border-bottom:1px solid var(--ink)}
td{padding:18px 14px 18px 0;border-bottom:1px solid var(--line);vertical-align:top;color:var(--ink-2);line-height:1.55}
td:first-child{font-weight:600;color:var(--ink);white-space:nowrap}
tr:last-child td{border-bottom:0}

.pager{display:flex;justify-content:space-between;gap:24px;padding:48px 64px 80px;border-top:1px solid var(--line)}
.pager a{border:0;display:flex;flex-direction:column;gap:6px;padding:20px 24px;border-radius:12px;background:var(--soft);max-width:280px;transition:background .15s}
.pager a:hover{background:var(--accent-soft)}
.pager .pn{font-size:11px;letter-spacing:.14em;text-transform:uppercase;color:var(--muted);font-weight:600}
.pager .pt{font-size:16px;font-weight:600;color:var(--ink)}
.pager .next{text-align:right;align-self:flex-end}

.cover{background:radial-gradient(120% 130% at 12% 0%,#13242c 0%,#0d151c 55%,#0a2c29 100%);color:#fff;padding:140px 0 88px}
.cover-kicker{font-size:12px;letter-spacing:.2em;text-transform:uppercase;color:rgba(255,255,255,.5);font-weight:600;margin-bottom:32px}
.cover h1{font-size:clamp(52px,8vw,112px);line-height:.95;letter-spacing:-.04em;font-weight:700;margin-bottom:28px;max-width:12ch}
.cover-sub{font-size:clamp(20px,2.4vw,28px);line-height:1.4;color:rgba(255,255,255,.75);max-width:34ch;margin-bottom:56px}
.cover-meta{font-size:12px;letter-spacing:.16em;text-transform:uppercase;color:rgba(255,255,255,.4);font-weight:500}

.hub{padding:80px 0 100px}
.hub-grid{display:grid;grid-template-columns:repeat(2,1fr);gap:20px;margin-top:40px}
.hub-card{display:block;border:1px solid var(--line);border-radius:16px;padding:32px;background:#fff;border-bottom:1px solid var(--line);transition:border-color .15s,background .15s}
.hub-card:hover{border-color:var(--accent);background:var(--accent-soft)}
.hub-card .hn{font-size:12px;letter-spacing:.14em;font-weight:600;color:var(--accent-ink);margin-bottom:12px;display:block}
.hub-card h3{font-size:22px;font-weight:600;letter-spacing:-.015em;line-height:1.25;margin-bottom:10px;color:var(--ink)}
.hub-card p{font-size:15px;line-height:1.55;color:var(--muted);margin:0;max-width:44ch}

@media (max-width:960px){
  .sidebar{position:relative;width:100%;height:auto;padding:24px 0;display:flex;flex-wrap:wrap;align-items:center;gap:0 24px;border-right:0;border-bottom:1px solid var(--line)}
  .brand{padding:0 20px 8px;width:100%}
  .nav-list{display:flex;flex-wrap:wrap;gap:2px 6px;padding:0 16px}
  .nav-list a{padding:6px 10px;font-size:13px;border-left:0;border-radius:8px}
  .nav-list a .n{display:none}
  .nav-foot{display:none}
  .main{margin-left:0}
  .wrap{padding:0 32px}
  .pager{padding:36px 32px 56px}
  .cards.g2,.cards.g3,.hub-grid{grid-template-columns:1fr}
}
@media (max-width:640px){
  body{font-size:17px}
  .page-hero{padding:80px 0 44px}
  .section-body{padding:56px 0}
  .card{padding:24px}
  .callout{padding:22px 22px}
  .pull{padding-left:22px}
  .pager{flex-direction:column}
  .pager a{max-width:100%}
  .pager .next{text-align:left;align-self:flex-start}
}
EOCSS

# ============================================================
# shared.js
# ============================================================
cat > shared.js << 'EOJS'
(function(){
  var current = document.body.getAttribute('data-section');
  if(!current) return;
  document.querySelectorAll('.nav-list a').forEach(function(a){
    if(a.getAttribute('data-section') === current) a.classList.add('active');
  });
})();
EOJS

# ============================================================
# index.html
# ============================================================
cat > index.html << 'EOIDX'
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Wibmo App — Every card. Every bank. One app.</title>
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
<link rel="stylesheet" href="shared.css">
</head>
<body data-section="index">

<header class="cover">
  <div class="wrap">
    <div class="cover-kicker">Product vision · Wibmo</div>
    <h1>Wibmo App</h1>
    <p class="cover-sub">Every card you own. Every bank. One app.</p>
    <div class="cover-meta">Draft · December 2026</div>
  </div>
</header>

<section class="hub">
  <div class="wrap">
    <div class="block-title">Contents</div>
    <div class="hub-grid">
      <a class="hub-card" href="01-summary.html"><span class="hn">01</span><h3>The whole thing on one page</h3><p>What Wibmo App is, what it isn't, and why it can exist now.</p></a>
      <a class="hub-card" href="02-problem.html"><span class="hn">02</span><h3>The problem</h3><p>Four moments in the life of a card where the experience breaks.</p></a>
      <a class="hub-card" href="03-insight.html"><span class="hn">03</span><h3>The insight</h3><p>The pieces existed. The channel didn't. What changed between 2022 and 2026.</p></a>
      <a class="hub-card" href="04-product.html"><span class="hn">04</span><h3>The product</h3><p>What it is, what it isn't, and the two flows that define it.</p></a>
      <a class="hub-card" href="05-experience.html"><span class="hn">05</span><h3>The experience</h3><p>Eight seconds at checkout. One biometric. The card that arrives before you ask.</p></a>
      <a class="hub-card" href="06-why-wibmo.html"><span class="hn">06</span><h3>Why Wibmo</h3><p>Five capabilities that exist today — and that competitors have one or two of.</p></a>
      <a class="hub-card" href="07-outcomes.html"><span class="hn">07</span><h3>What each party gets</h3><p>The bank, the payment aggregator, the merchant and the customer.</p></a>
      <a class="hub-card" href="08-foundation.html"><span class="hn">08</span><h3>The foundation</h3><p>RBI, EMVCo, network rules and PCI — why this is legitimate.</p></a>
      <a class="hub-card" href="09-beyond.html"><span class="hn">09</span><h3>What this becomes</h3><p>The same capability extends. Where it goes after cards.</p></a>
      <a class="hub-card" href="10-validation.html"><span class="hn">10</span><h3>What has to be true</h3><p>The proof points that determine whether this is real.</p></a>
      <a class="hub-card" href="11-references.html"><span class="hn">11</span><h3>References</h3><p>Sources, regulations and deployment evidence.</p></a>
    </div>
  </div>
</section>

<script src="shared.js"></script>
</body>
</html>
EOIDX

# ============================================================
# 01-summary.html
# ============================================================
cat > 01-summary.html << 'EOS01'
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>01 · Summary — Wibmo App</title>
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
<link rel="stylesheet" href="shared.css">
</head>
<body data-section="01">
<nav class="sidebar" aria-label="Sections">
  <a class="brand" href="index.html"><span class="brand-kicker">Wibmo</span><span class="brand-name">Wibmo App</span></a>
  <ol class="nav-list">
    <li><a href="01-summary.html" data-section="01"><span class="n">01</span>Summary</a></li>
    <li><a href="02-problem.html" data-section="02"><span class="n">02</span>The problem</a></li>
    <li><a href="03-insight.html" data-section="03"><span class="n">03</span>The insight</a></li>
    <li><a href="04-product.html" data-section="04"><span class="n">04</span>The product</a></li>
    <li><a href="05-experience.html" data-section="05"><span class="n">05</span>The experience</a></li>
    <li><a href="06-why-wibmo.html" data-section="06"><span class="n">06</span>Why Wibmo</a></li>
    <li><a href="07-outcomes.html" data-section="07"><span class="n">07</span>What each party gets</a></li>
    <li><a href="08-foundation.html" data-section="08"><span class="n">08</span>The foundation</a></li>
    <li><a href="09-beyond.html" data-section="09"><span class="n">09</span>What this becomes</a></li>
    <li><a href="10-validation.html" data-section="10"><span class="n">10</span>What has to be true</a></li>
    <li><a href="11-references.html" data-section="11"><span class="n">11</span>References</a></li>
  </ol>
  <div class="nav-foot">Draft · December 2026</div>
</nav>

<main class="main">
  <header class="page-hero">
    <div class="wrap">
      <div class="page-kicker">01 — Summary</div>
      <h1>Every card. Every bank. One app.</h1>
      <p class="page-lead">Wibmo App is a single authenticated surface that connects a customer's cards, banks and merchants — and the infrastructure that already sits behind them.</p>
    </div>
  </header>

  <section class="section-body">
    <div class="wrap">
      <div class="block-title">The problem, in one sentence</div>
      <p>A card you own should not take fifteen minutes to activate, fifty seconds to use, or a web search to find out whether it is the right card for the purchase.</p>

      <div class="block-title" style="margin-top:56px">The insight, in one sentence</div>
      <p>The pieces that make this possible — issuer authentication, tokenization, passkeys, risk — already exist inside Wibmo and the banks. What was missing was a channel to connect them.</p>
    </div>
  </section>

  <section class="section-body">
    <div class="wrap">
      <div class="block-title">What it is</div>
      <h2 class="sub">Three claims, and nothing more</h2>
      <div class="cards g3">
        <div class="card"><span class="num">01</span><h4>Cards arrive before the customer asks</h4><p>Issued in core banking, pushed to the app, visible in seconds. No sixteen digits. No CVV. No OTP.</p></div>
        <div class="card"><span class="num">02</span><h4>One biometric authenticates everything</h4><p>Card payment, bank transfer, enterprise MFA — the same device, the same fingerprint, the same trust.</p></div>
        <div class="card"><span class="num">03</span><h4>The checkout chooses the card</h4><p>Transaction context arrives first. The app compares eligible cards and recommends the one that saves the most.</p></div>
      </div>
    </div>
  </section>

  <section class="section-body">
    <div class="wrap">
      <div class="block-title">What it isn't</div>
      <p>Not a wallet. Not a super app. Not a replacement for the bank. A channel between them — built on the authentication and tokenisation infrastructure that already exists.</p>

      <div class="block-title" style="margin-top:56px">Why Wibmo</div>
      <p>Five capabilities that exist today — issuer ACS deployments, network certifications, token hub, issuer relationships, risk platform — and that the competitors have one or two of. The next sections show what each one is and why it matters.</p>

      <div class="block-title" style="margin-top:56px">What has to be true</div>
      <p>One bank pushes cards. One payment aggregator adds "Wibmo Pay". One customer completes a transaction in under ten seconds and comes back.</p>

      <div class="pull">The customer is not asking for a new app. The customer is asking for the four apps they already carry to stop disagreeing.</div>
    </div>
  </section>

  <nav class="pager">
    <a href="index.html"><span class="pn">← Back</span><span class="pt">Contents</span></a>
    <a class="next" href="02-problem.html"><span class="pn">Next →</span><span class="pt">02 · The problem</span></a>
  </nav>
</main>
<script src="shared.js"></script>
</body>
</html>
EOS01

# ============================================================
# 02-problem.html
# ============================================================
cat > 02-problem.html << 'EOS02'
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>02 · The problem — Wibmo App</title>
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
<link rel="stylesheet" href="shared.css">
</head>
<body data-section="02">
<nav class="sidebar" aria-label="Sections">
  <a class="brand" href="index.html"><span class="brand-kicker">Wibmo</span><span class="brand-name">Wibmo App</span></a>
  <ol class="nav-list">
    <li><a href="01-summary.html" data-section="01"><span class="n">01</span>Summary</a></li>
    <li><a href="02-problem.html" data-section="02"><span class="n">02</span>The problem</a></li>
    <li><a href="03-insight.html" data-section="03"><span class="n">03</span>The insight</a></li>
    <li><a href="04-product.html" data-section="04"><span class="n">04</span>The product</a></li>
    <li><a href="05-experience.html" data-section="05"><span class="n">05</span>The experience</a></li>
    <li><a href="06-why-wibmo.html" data-section="06"><span class="n">06</span>Why Wibmo</a></li>
    <li><a href="07-outcomes.html" data-section="07"><span class="n">07</span>What each party gets</a></li>
    <li><a href="08-foundation.html" data-section="08"><span class="n">08</span>The foundation</a></li>
    <li><a href="09-beyond.html" data-section="09"><span class="n">09</span>What this becomes</a></li>
    <li><a href="10-validation.html" data-section="10"><span class="n">10</span>What has to be true</a></li>
    <li><a href="11-references.html" data-section="11"><span class="n">11</span>References</a></li>
  </ol>
  <div class="nav-foot">Draft · December 2026</div>
</nav>

<main class="main">
  <header class="page-hero">
    <div class="wrap">
      <div class="page-kicker">02 — The problem</div>
      <h1>A card you own should not be this hard to use.</h1>
      <p class="page-lead">Four moments in the life of a card where the experience breaks — and where the customer quietly gives up.</p>
    </div>
  </header>

  <section class="section-body">
    <div class="wrap">
      <ol class="steps">
        <li><strong>The card that arrives and sits</strong><p>Issued in core banking, posted, delivered. Fifteen minutes to activate: sixteen digits, an expiry date, a CVV, an OTP. First transaction, on average, twenty days after issuance. Half the cards never get used at all.</p></li>
        <li><strong>The checkout that fails</strong><p>Choose a card. Wait for SMS. Wait again. Copy the OTP. Switch back. Timeout. Fail. Try again. Fifteen percent of payments never complete — and the merchant, the aggregator and the issuer each pay for that failure in their own way.</p></li>
        <li><strong>The card you can't compare</strong><p>Four cards in four apps. Which one has the offer for this merchant? Which one has reward points that matter? Which one will actually approve this amount? The customer guesses — and usually guesses wrong.</p></li>
        <li><strong>The second app that doesn't exist</strong><p>The bank app authenticates the bank. The merchant app authenticates the merchant. The enterprise VPN authenticates the enterprise. The customer carries four authenticators for one identity.</p></li>
      </ol>
    </div>
  </section>

  <section class="section-body">
    <div class="wrap">
      <div class="block-title">What the numbers say</div>
      <div class="stat-row">
        <div class="stat"><span class="stat-num">~45%</span><span class="stat-lbl">Cards activated within 90 days of issuance</span></div>
        <div class="stat"><span class="stat-num">~15%</span><span class="stat-lbl">Payments that fail at the authentication step</span></div>
        <div class="stat"><span class="stat-num">~50s</span><span class="stat-lbl">Median time for an OTP-based checkout</span></div>
        <div class="stat"><span class="stat-num">~20 days</span><span class="stat-lbl">Time to first transaction after card issuance</span></div>
      </div>
      <div class="pull">The customer is not asking for a new app. The customer is asking for the four apps they already carry to stop disagreeing.</div>
    </div>
  </section>

  <nav class="pager">
    <a href="01-summary.html"><span class="pn">← Previous</span><span class="pt">01 · Summary</span></a>
    <a class="next" href="03-insight.html"><span class="pn">Next →</span><span class="pt">03 · The insight</span></a>
  </nav>
</main>
<script src="shared.js"></script>
</body>
</html>
EOS02

# ============================================================
# 03-insight.html
# ============================================================
cat > 03-insight.html << 'EOS03'
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>03 · The insight — Wibmo App</title>
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
<link rel="stylesheet" href="shared.css">
</head>
<body data-section="03">
<nav class="sidebar" aria-label="Sections">
  <a class="brand" href="index.html"><span class="brand-kicker">Wibmo</span><span class="brand-name">Wibmo App</span></a>
  <ol class="nav-list">
    <li><a href="01-summary.html" data-section="01"><span class="n">01</span>Summary</a></li>
    <li><a href="02-problem.html" data-section="02"><span class="n">02</span>The problem</a></li>
    <li><a href="03-insight.html" data-section="03"><span class="n">03</span>The insight</a></li>
    <li><a href="04-product.html" data-section="04"><span class="n">04</span>The product</a></li>
    <li><a href="05-experience.html" data-section="05"><span class="n">05</span>The experience</a></li>
    <li><a href="06-why-wibmo.html" data-section="06"><span class="n">06</span>Why Wibmo</a></li>
    <li><a href="07-outcomes.html" data-section="07"><span class="n">07</span>What each party gets</a></li>
    <li><a href="08-foundation.html" data-section="08"><span class="n">08</span>The foundation</a></li>
    <li><a href="09-beyond.html" data-section="09"><span class="n">09</span>What this becomes</a></li>
    <li><a href="10-validation.html" data-section="10"><span class="n">10</span>What has to be true</a></li>
    <li><a href="11-references.html" data-section="11"><span class="n">11</span>References</a></li>
  </ol>
  <div class="nav-foot">Draft · December 2026</div>
</nav>

<main class="main">
  <header class="page-hero">
    <div class="wrap">
      <div class="page-kicker">03 — The insight</div>
      <h1>The pieces existed. The channel didn't.</h1>
      <p class="page-lead">Between 2022 and 2026, three things changed that turned this from a research project into a wiring problem.</p>
    </div>
  </header>

  <section class="section-body">
    <div class="wrap">
      <div class="cards g3">
        <div class="card"><span class="num">2022</span><h4>Tokenization made card data portable</h4><p>RBI's card data rules forced the ecosystem to tokenize. Once cards were tokens, the issuer's token vault became the only source of truth — and Wibmo runs one for the issuers.</p></div>
        <div class="card"><span class="num">2025</span><h4>Authentication opened</h4><p>RBI's authentication directions explicitly permit any method that meets the principles. Biometrics, passkeys, device-bound approval — no longer alternatives to be negotiated, but methods to be certified.</p></div>
        <div class="card"><span class="num">2026</span><h4>The networks certified multi-bank hubs</h4><p>Visa and Mastercard both run token services that a single token hub can connect to. A shared platform is now a certified configuration, not a custom build.</p></div>
      </div>
    </div>
  </section>

  <section class="section-body">
    <div class="wrap">
      <div class="block-title">What was missing</div>
      <h2 class="sub">A channel — not a capability</h2>
      <p>Every individual piece existed: issuer authentication, tokenisation, passkeys, risk scoring, card lifecycle APIs. What didn't exist was a single surface that connected them on behalf of the customer — because no one party had all the pieces at once.</p>
      <p>Google Wallet has the app but not the issuer ACS deployments. Apple Pay has the device but not the network-level issuer integration. CRED has the customer but not the token hub. OneCard has a card but not a portfolio of them.</p>
      <div class="callout"><span class="label">The question that follows</span><p>If the insight is a channel, then the strategic question is not "what feature set does the app have?" — it is "who can actually build the channel?" The next three sections answer that.</p></div>
      <div class="pull">What was a research project in 2021 became a wiring problem in 2026.</div>
    </div>
  </section>

  <nav class="pager">
    <a href="02-problem.html"><span class="pn">← Previous</span><span class="pt">02 · The problem</span></a>
    <a class="next" href="04-product.html"><span class="pn">Next →</span><span class="pt">04 · The product</span></a>
  </nav>
</main>
<script src="shared.js"></script>
</body>
</html>
EOS03

# ============================================================
# 04-product.html
# ============================================================
cat > 04-product.html << 'EOS04'
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>04 · The product — Wibmo App</title>
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
<link rel="stylesheet" href="shared.css">
</head>
<body data-section="04">
<nav class="sidebar" aria-label="Sections">
  <a class="brand" href="index.html"><span class="brand-kicker">Wibmo</span><span class="brand-name">Wibmo App</span></a>
  <ol class="nav-list">
    <li><a href="01-summary.html" data-section="01"><span class="n">01</span>Summary</a></li>
    <li><a href="02-problem.html" data-section="02"><span class="n">02</span>The problem</a></li>
    <li><a href="03-insight.html" data-section="03"><span class="n">03</span>The insight</a></li>
    <li><a href="04-product.html" data-section="04"><span class="n">04</span>The product</a></li>
    <li><a href="05-experience.html" data-section="05"><span class="n">05</span>The experience</a></li>
    <li><a href="06-why-wibmo.html" data-section="06"><span class="n">06</span>Why Wibmo</a></li>
    <li><a href="07-outcomes.html" data-section="07"><span class="n">07</span>What each party gets</a></li>
    <li><a href="08-foundation.html" data-section="08"><span class="n">08</span>The foundation</a></li>
    <li><a href="09-beyond.html" data-section="09"><span class="n">09</span>What this becomes</a></li>
    <li><a href="10-validation.html" data-section="10"><span class="n">10</span>What has to be true</a></li>
    <li><a href="11-references.html" data-section="11"><span class="n">11</span>References</a></li>
  </ol>
  <div class="nav-foot">Draft · December 2026</div>
</nav>

<main class="main">
  <header class="page-hero">
    <div class="wrap">
      <div class="page-kicker">04 — The product</div>
      <h1>What the app is, in one page.</h1>
      <p class="page-lead">A customer-facing channel that connects cards, banks and merchants. Nothing more, and nothing less.</p>
    </div>
  </header>

  <section class="section-body">
    <div class="wrap">
      <div class="block-title">What it is</div>
      <h2 class="sub">A single authenticated surface</h2>
      <div class="cards g2">
        <div class="card soft"><h4>Cards arrive automatically</h4><p>The bank issues the card in core banking and pushes it to Wibmo via API. The card appears in the app before the customer thinks to look for it.</p></div>
        <div class="card soft"><h4>One biometric authenticates everything</h4><p>The same device-bound fingerprint or face authenticates a card payment, a bank transfer and an enterprise MFA prompt.</p></div>
        <div class="card soft"><h4>The checkout compares cards</h4><p>Transaction context arrives first. The app pulls live data for each eligible card and recommends the highest-value option.</p></div>
        <div class="card soft"><h4>All banks in one view</h4><p>HDFC, SBI, ICICI, Axis — visible together. Limits, controls, offers and rewards, in one place.</p></div>
      </div>
    </div>
  </section>

  <section class="section-body">
    <div class="wrap">
      <div class="block-title">What it isn't</div>
      <p>Not a wallet. Not a super app. Not a replacement for the bank. A channel between them — built on the authentication and tokenisation infrastructure that already exists.</p>
    </div>
  </section>

  <section class="section-body">
    <div class="wrap">
      <div class="block-title">The two flows that define it</div>
      <h2 class="sub">Issuance and checkout</h2>

      <h3 class="sub" style="margin-top:40px">Card issuance → app</h3>
      <div class="flow">
        <div class="flow-step"><span class="fn">STEP 01</span><strong>Bank issues card</strong><span>Core banking creates the card.</span></div>
        <div class="flow-step"><span class="fn">STEP 02</span><strong>Bank calls Wibmo API</strong><span>Card hash, BIN, last four, network, mobile number.</span></div>
        <div class="flow-step"><span class="fn">STEP 03</span><strong>Card appears in app</strong><span>Visible immediately. Notification sent.</span></div>
        <div class="flow-step"><span class="fn">STEP 04</span><strong>One biometric tokenises all</strong><span>Every eligible card, every bank, one action.</span></div>
      </div>
      <p><strong>Time:</strong> issuance to ready-for-transaction under five minutes, versus fifteen to thirty days for the industry average.</p>

      <h3 class="sub" style="margin-top:56px">Checkout</h3>
      <div class="flow">
        <div class="flow-step"><span class="fn">STEP 01</span><strong>Customer selects Wibmo Pay</strong><span>Shown alongside UPI, cards and wallets.</span></div>
        <div class="flow-step"><span class="fn">STEP 02</span><strong>App opens via deep link</strong><span>Context arrives: amount, merchant, category.</span></div>
        <div class="flow-step"><span class="fn">STEP 03</span><strong>App pulls card data</strong><span>Limits, controls, offers, rewards — under 500ms.</span></div>
        <div class="flow-step"><span class="fn">STEP 04</span><strong>Best card recommended</strong><span>Net benefit calculated per card.</span></div>
        <div class="flow-step"><span class="fn">STEP 05</span><strong>One biometric approves</strong><span>Authorization sent. Done in eight seconds.</span></div>
      </div>
      <p><strong>Time:</strong> eight seconds total, versus sixty seconds with OTP. <strong>Failure rate:</strong> five percent, versus fifteen.</p>

      <div class="callout">
        <span class="label">The architecture decision that makes it work</span>
        <p>When the payment aggregator creates the transaction request, it is not mapped to a specific card. Context arrives at the app first. The app pulls live data for all eligible cards. The customer chooses — after seeing the actual benefit.</p>
        <p>Apple Pay and Google Wallet require the card to be selected before the transaction details are known. That is the difference between a wallet and a decision layer.</p>
      </div>
    </div>
  </section>

  <nav class="pager">
    <a href="03-insight.html"><span class="pn">← Previous</span><span class="pt">03 · The insight</span></a>
    <a class="next" href="05-experience.html"><span class="pn">Next →</span><span class="pt">05 · The experience</span></a>
  </nav>
</main>
<script src="shared.js"></script>
</body>
</html>
EOS04

# ============================================================
# 05-experience.html
# ============================================================
cat > 05-experience.html << 'EOS05'
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>05 · The experience — Wibmo App</title>
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
<link rel="stylesheet" href="shared.css">
</head>
<body data-section="05">
<nav class="sidebar" aria-label="Sections">
  <a class="brand" href="index.html"><span class="brand-kicker">Wibmo</span><span class="brand-name">Wibmo App</span></a>
  <ol class="nav-list">
    <li><a href="01-summary.html" data-section="01"><span class="n">01</span>Summary</a></li>
    <li><a href="02-problem.html" data-section="02"><span class="n">02</span>The problem</a></li>
    <li><a href="03-insight.html" data-section="03"><span class="n">03</span>The insight</a></li>
    <li><a href="04-product.html" data-section="04"><span class="n">04</span>The product</a></li>
    <li><a href="05-experience.html" data-section="05"><span class="n">05</span>The experience</a></li>
    <li><a href="06-why-wibmo.html" data-section="06"><span class="n">06</span>Why Wibmo</a></li>
    <li><a href="07-outcomes.html" data-section="07"><span class="n">07</span>What each party gets</a></li>
    <li><a href="08-foundation.html" data-section="08"><span class="n">08</span>The foundation</a></li>
    <li><a href="09-beyond.html" data-section="09"><span class="n">09</span>What this becomes</a></li>
    <li><a href="10-validation.html" data-section="10"><span class="n">10</span>What has to be true</a></li>
    <li><a href="11-references.html" data-section="11"><span class="n">11</span>References</a></li>
  </ol>
  <div class="nav-foot">Draft · December 2026</div>
</nav>

<main class="main">
  <header class="page-hero">
    <div class="wrap">
      <div class="page-kicker">05 — The experience</div>
      <h1>Eight seconds at checkout.</h1>
      <p class="page-lead">The app does not ask the customer to do anything the customer was already not doing. It moves the steps.</p>
    </div>
  </header>

  <section class="section-body">
    <div class="wrap">
      <div class="block-title">The card arrives before you ask</div>
      <p>The card is issued in core banking. Within seconds, it is visible in the app. There is nothing to type, nothing to verify, nothing to wait for.</p>
      <div class="flow">
        <div class="flow-step"><span class="fn">BANK</span><strong>Card issued</strong><span>Core banking creates the card.</span></div>
        <div class="flow-step"><span class="fn">WIBMO</span><strong>Card pushed</strong><span>API call under 100ms.</span></div>
        <div class="flow-step"><span class="fn">APP</span><strong>Notification sent</strong><span>"New card added from [Bank]"</span></div>
        <div class="flow-step"><span class="fn">CUSTOMER</span><strong>One tap, one biometric</strong><span>All eligible cards tokenised together.</span></div>
      </div>
      <p>No sixteen digits. No expiry date. No CVV. No per-card OTP. The industry average for a card to become usable is fifteen to thirty days. Here it is under five minutes.</p>
    </div>
  </section>

  <section class="section-body">
    <div class="wrap">
      <div class="block-title">One biometric, four surfaces</div>
      <p>The same fingerprint that approves a card payment also approves a bank transfer, an enterprise MFA prompt and an insurance claim. One device, one identity, one trust anchor.</p>
      <div class="cards g2">
        <div class="card soft"><h4>Card payment</h4><p>At any participating merchant checkout, approve with a single fingerprint. No OTP to wait for.</p></div>
        <div class="card soft"><h4>Banking action</h4><p>High-value transfer, beneficiary creation, profile change — the same biometric, the same device.</p></div>
        <div class="card soft"><h4>Enterprise MFA</h4><p>Office VPN, system access, admin console — the same app, the same fingerprint.</p></div>
        <div class="card soft"><h4>Cross-industry action</h4><p>Insurance claim, telecom SIM replacement, subscription approval — one identity, reusable.</p></div>
      </div>
    </div>
  </section>

  <section class="section-body">
    <div class="wrap">
      <div class="block-title">The checkout that compares</div>
      <p>The payment aggregator opens the app with the transaction context — amount, merchant, category — but no card selected. The app pulls live data for every eligible card and calculates the net benefit. The customer sees the recommendation, agrees or chooses differently, and approves with a fingerprint.</p>
      <div class="callout">
        <span class="label">What the customer actually sees</span>
        <p><strong>HDFC Regalia:</strong> Save ₹500 — 10% discount, max ₹500, on this merchant.</p>
        <p><strong>SBI Cashback:</strong> Earn ₹100 cashback — 1% on ₹10,000.</p>
        <p><strong>ICICI Coral:</strong> 80 reward points — estimated value ₹20.</p>
        <p><strong>Recommended:</strong> HDFC Regalia. Tap to approve.</p>
      </div>
      <p>The customer is not reading a promotional banner. The customer is reading the actual net benefit for this specific transaction, calculated from live data.</p>
    </div>
  </section>

  <section class="section-body">
    <div class="wrap">
      <div class="block-title">Time saved</div>
      <div class="stat-row">
        <div class="stat"><span class="stat-num">50s → 8s</span><span class="stat-lbl">Checkout authentication, OTP to biometric</span></div>
        <div class="stat"><span class="stat-num">15 min → 0</span><span class="stat-lbl">Card setup time, manual entry eliminated</span></div>
        <div class="stat"><span class="stat-num">20 days → &lt;1</span><span class="stat-lbl">Time from issuance to first transaction</span></div>
        <div class="stat"><span class="stat-num">15% → 5%</span><span class="stat-lbl">Payment failure rate at authentication</span></div>
      </div>
      <div class="pull">Every second removed is a second the customer did not have to spend on authentication that did not need to happen.</div>
    </div>
  </section>

  <nav class="pager">
    <a href="04-product.html"><span class="pn">← Previous</span><span class="pt">04 · The product</span></a>
    <a class="next" href="06-why-wibmo.html"><span class="pn">Next →</span><span class="pt">06 · Why Wibmo</span></a>
  </nav>
</main>
<script src="shared.js"></script>
</body>
</html>
EOS05

# ============================================================
# 06-why-wibmo.html
# ============================================================
cat > 06-why-wibmo.html << 'EOS06'
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>06 · Why Wibmo — Wibmo App</title>
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
<link rel="stylesheet" href="shared.css">
</head>
<body data-section="06">
<nav class="sidebar" aria-label="Sections">
  <a class="brand" href="index.html"><span class="brand-kicker">Wibmo</span><span class="brand-name">Wibmo App</span></a>
  <ol class="nav-list">
    <li><a href="01-summary.html" data-section="01"><span class="n">01</span>Summary</a></li>
    <li><a href="02-problem.html" data-section="02"><span class="n">02</span>The problem</a></li>
    <li><a href="03-insight.html" data-section="03"><span class="n">03</span>The insight</a></li>
    <li><a href="04-product.html" data-section="04"><span class="n">04</span>The product</a></li>
    <li><a href="05-experience.html" data-section="05"><span class="n">05</span>The experience</a></li>
    <li><a href="06-why-wibmo.html" data-section="06"><span class="n">06</span>Why Wibmo</a></li>
    <li><a href="07-outcomes.html" data-section="07"><span class="n">07</span>What each party gets</a></li>
    <li><a href="08-foundation.html" data-section="08"><span class="n">08</span>The foundation</a></li>
    <li><a href="09-beyond.html" data-section="09"><span class="n">09</span>What this becomes</a></li>
    <li><a href="10-validation.html" data-section="10"><span class="n">10</span>What has to be true</a></li>
    <li><a href="11-references.html" data-section="11"><span class="n">11</span>References</a></li>
  </ol>
  <div class="nav-foot">Draft · December 2026</div>
</nav>

<main class="main">
  <header class="page-hero">
    <div class="wrap">
      <div class="page-kicker">06 — Why Wibmo</div>
      <h1>Five capabilities that exist today.</h1>
      <p class="page-lead">Competitors have one or two. The combination is what makes the channel buildable.</p>
    </div>
  </header>

  <section class="section-body">
    <div class="wrap">
      <div class="block-title">The five capabilities</div>
      <div class="cards g2">
        <div class="card"><span class="num">01</span><h4>Issuer ACS deployments</h4><p>3DS authentication live with major issuers. Real-time access to card transactions. Transaction-level integration with issuer systems.</p></div>
        <div class="card"><span class="num">02</span><h4>Network certifications</h4><p>Visa Token Service Provider certified. Mastercard Digital Enablement Service certified. RuPay tokenization certified via NPCI.</p></div>
        <div class="card"><span class="num">03</span><h4>Token Hub infrastructure</h4><p>Issuer Token Hub live. Token lifecycle management operational. Multi-network support across Visa, Mastercard and RuPay.</p></div>
        <div class="card"><span class="num">04</span><h4>Multi-issuer relationships</h4><p>Commercial agreements with banks established. Trusted authentication provider position. Existing integration points active.</p></div>
        <div class="card"><span class="num">05</span><h4>Risk platform and passkeys</h4><p>Fraud detection algorithms running. Device intelligence live. Visa Payment Passkey and Mastercard Payment Passkey integrated.</p></div>
      </div>
    </div>
  </section>

  <section class="section-body">
    <div class="wrap">
      <div class="block-title">What competitors cannot do</div>
      <div class="table-wrap">
        <table>
          <thead>
            <tr><th>Platform</th><th>What they lack</th><th>Why it blocks them</th></tr>
          </thead>
          <tbody>
            <tr><td>Google Wallet</td><td>No issuer ACS deployments. No multi-issuer token hub. Per-issuer TSM infrastructure required.</td><td>Cannot auto-provision cards when issued. Cannot tokenise without user entering CVV and OTP. Cannot pull real-time card intelligence at transaction time.</td></tr>
            <tr><td>Apple Pay</td><td>No network-level issuer integration. Bilateral agreements per bank. Device Secure Element dependency.</td><td>Cannot access issuer portfolio automatically. Manual card addition required. NFC terminal dependency. Took ten years to launch in India.</td></tr>
            <tr><td>CRED</td><td>No tokenisation capability. No network integration. No authentication infrastructure.</td><td>Bill payment only. Cannot be used at checkout. Not a payment authorisation method. Read-only card access.</td></tr>
            <tr><td>OneCard</td><td>Single issuer model. No multi-bank orchestration.</td><td>Cannot manage cards from other banks. Limited to own card portfolio. Customer must apply for a new card.</td></tr>
          </tbody>
        </table>
      </div>
    </div>
  </section>

  <section class="section-body">
    <div class="wrap">
      <div class="callout">
        <span class="label">The fundamental barrier</span>
        <p>Building this construct requires all five capabilities simultaneously: issuer ACS deployments, network certifications, token hub infrastructure, multi-issuer commercial relationships and a risk management platform.</p>
        <p>Wibmo has all five today. Competitors have one or two at most.</p>
      </div>
    </div>
  </section>

  <nav class="pager">
    <a href="05-experience.html"><span class="pn">← Previous</span><span class="pt">05 · The experience</span></a>
    <a class="next" href="07-outcomes.html"><span class="pn">Next →</span><span class="pt">07 · What each party gets</span></a>
  </nav>
</main>
<script src="shared.js"></script>
</body>
</html>
EOS06

# ============================================================
# 07-outcomes.html
# ============================================================
cat > 07-outcomes.html << 'EOS07'
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>07 · What each party gets — Wibmo App</title>
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
<link rel="stylesheet" href="shared.css">
</head>
<body data-section="07">
<nav class="sidebar" aria-label="Sections">
  <a class="brand" href="index.html"><span class="brand-kicker">Wibmo</span><span class="brand-name">Wibmo App</span></a>
  <ol class="nav-list">
    <li><a href="01-summary.html" data-section="01"><span class="n">01</span>Summary</a></li>
    <li><a href="02-problem.html" data-section="02"><span class="n">02</span>The problem</a></li>
    <li><a href="03-insight.html" data-section="03"><span class="n">03</span>The insight</a></li>
    <li><a href="04-product.html" data-section="04"><span class="n">04</span>The product</a></li>
    <li><a href="05-experience.html" data-section="05"><span class="n">05</span>The experience</a></li>
    <li><a href="06-why-wibmo.html" data-section="06"><span class="n">06</span>Why Wibmo</a></li>
    <li><a href="07-outcomes.html" data-section="07"><span class="n">07</span>What each party gets</a></li>
    <li><a href="08-foundation.html" data-section="08"><span class="n">08</span>The foundation</a></li>
    <li><a href="09-beyond.html" data-section="09"><span class="n">09</span>What this becomes</a></li>
    <li><a href="10-validation.html" data-section="10"><span class="n">10</span>What has to be true</a></li>
    <li><a href="11-references.html" data-section="11"><span class="n">11</span>References</a></li>
  </ol>
  <div class="nav-foot">Draft · December 2026</div>
</nav>

<main class="main">
  <header class="page-hero">
    <div class="wrap">
      <div class="page-kicker">07 — What each party gets</div>
      <h1>Four parties. One transaction.</h1>
      <p class="page-lead">Each party gains something different from the same eight seconds. The section shows what each pays and what each earns.</p>
    </div>
  </header>

  <section class="section-body">
    <div class="wrap">
      <h3 class="sub">Bank</h3>
      <div class="cards g2">
        <div class="card"><h4>What the bank pays Wibmo</h4><p>Card provisioning, one-time fee when a card is pushed. Tokenisation, per-card. Authentication, per-transaction. Card controls SaaS, monthly per active card.</p></div>
        <div class="card"><h4>What the bank earns</h4><p>More active cards. Faster activation. Higher usage. Lower SMS costs. Better completion. Interchange on cards that would otherwise sit unused.</p></div>
      </div>
      <div class="callout">
        <span class="label">Example — bank issues 10 lakh cards per year</span>
        <p>Activation improves from 45% to 80% = 3.5 lakh more active cards. At ₹500 average annual interchange per active card, that is ₹175 crore additional revenue per year. Usage frequency improves from twice per month to five times — a 2.5× multiplier on transaction volume.</p>
      </div>
    </div>
  </section>

  <section class="section-body">
    <div class="wrap">
      <h3 class="sub">Payment aggregator</h3>
      <div class="cards g2">
        <div class="card"><h4>What the PA pays Wibmo</h4><p>One-time integration fee. Per-transaction fee on successful Wibmo Pay transactions.</p></div>
        <div class="card"><h4>What the PA earns</h4><p>Conversion improves from 65% to 75% — ten percentage points. On existing GMV, ten percent more transactions complete, ten percent more fee revenue. Faster checkout. Lower failure rate. Competitive differentiation.</p></div>
      </div>
      <div class="callout">
        <span class="label">Example — PA processes ₹10,000 crore GMV per year</span>
        <p>At 2% fee, that is ₹200 crore revenue. Ten percentage points conversion improvement = ₹20 crore additional fee revenue. Net gain depends on Wibmo per-transaction pricing.</p>
      </div>
    </div>
  </section>

  <section class="section-body">
    <div class="wrap">
      <h3 class="sub">Merchant</h3>
      <div class="cards g2">
        <div class="card"><h4>What the merchant pays</h4><p>Zero. The PA handles the Wibmo integration. No merchant-specific effort. No NFC terminals. No hardware.</p></div>
        <div class="card"><h4>What the merchant earns</h4><p>Better conversion. Faster checkout. Lower abandonment. Ten percent more orders completed at zero additional cost.</p></div>
      </div>
      <div class="callout">
        <span class="label">Example — merchant processes ₹100 crore cart value per year</span>
        <p>At 65% conversion, that is ₹65 crore revenue. At 75% conversion, that is ₹75 crore — ₹10 crore additional revenue at zero merchant cost.</p>
      </div>
    </div>
  </section>

  <section class="section-body">
    <div class="wrap">
      <h3 class="sub">Customer</h3>
      <div class="cards g2">
        <div class="card"><h4>What the customer pays</h4><p>Zero. Free app. No subscription. No transaction fees.</p></div>
        <div class="card"><h4>What the customer gains</h4><p>Time saved per transaction — fifty seconds on average. Time saved on setup — fifteen minutes. Money saved — best card recommended, highest benefit applied. Better security — biometric-bound device, no SMS interception risk.</p></div>
      </div>
      <div class="pull">The customer does not pay for any of this. The customer is the reason the other three parties pay.</div>
    </div>
  </section>

  <nav class="pager">
    <a href="06-why-wibmo.html"><span class="pn">← Previous</span><span class="pt">06 · Why Wibmo</span></a>
    <a class="next" href="08-foundation.html"><span class="pn">Next →</span><span class="pt">08 · The foundation</span></a>
  </nav>
</main>
<script src="shared.js"></script>
</body>
</html>
EOS07

# ============================================================
# 08-foundation.html
# ============================================================
cat > 08-foundation.html << 'EOS08'
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>08 · The foundation — Wibmo App</title>
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
<link rel="stylesheet" href="shared.css">
</head>
<body data-section="08">
<nav class="sidebar" aria-label="Sections">
  <a class="brand" href="index.html"><span class="brand-kicker">Wibmo</span><span class="brand-name">Wibmo App</span></a>
  <ol class="nav-list">
    <li><a href="01-summary.html" data-section="01"><span class="n">01</span>Summary</a></li>
    <li><a href="02-problem.html" data-section="02"><span class="n">02</span>The problem</a></li>
    <li><a href="03-insight.html" data-section="03"><span class="n">03</span>The insight</a></li>
    <li><a href="04-product.html" data-section="04"><span class="n">04</span>The product</a></li>
    <li><a href="05-experience.html" data-section="05"><span class="n">05</span>The experience</a></li>
    <li><a href="06-why-wibmo.html" data-section="06"><span class="n">06</span>Why Wibmo</a></li>
    <li><a href="07-outcomes.html" data-section="07"><span class="n">07</span>What each party gets</a></li>
    <li><a href="08-foundation.html" data-section="08"><span class="n">08</span>The foundation</a></li>
    <li><a href="09-beyond.html" data-section="09"><span class="n">09</span>What this becomes</a></li>
    <li><a href="10-validation.html" data-section="10"><span class="n">10</span>What has to be true</a></li>
    <li><a href="11-references.html" data-section="11"><span class="n">11</span>References</a></li>
  </ol>
  <div class="nav-foot">Draft · December 2026</div>
</nav>

<main class="main">
  <header class="page-hero">
    <div class="wrap">
      <div class="page-kicker">08 — The foundation</div>
      <h1>Why this is legitimate.</h1>
      <p class="page-lead">The construct is not a workaround. It sits inside existing regulatory and network frameworks.</p>
    </div>
  </header>

  <section class="section-body">
    <div class="wrap">
      <div class="block-title">RBI</div>
      <ol class="steps">
        <li><strong>Tokenisation of Card Data, 2022</strong><p>Restriction on card data storage by merchants and aggregators. Tokenisation mandatory for recurring payments. Card data localised in India. Wibmo Token Hub compliant.</p></li>
        <li><strong>Authentication Mechanisms for Digital Payment Transactions Directions, 2025</strong><p>Alternative authentication frameworks permitted. Risk-based authentication allowed. Compliance timelines defined. Wibmo passkey infrastructure aligned.</p></li>
        <li><strong>Card Storage and Security</strong><p>PAN storage restrictions. Tokenisation as the alternative to card storage. Issuer responsibility for card data security. Wibmo operates as an issuer-authorised token service provider.</p></li>
      </ol>
    </div>
  </section>

  <section class="section-body">
    <div class="wrap">
      <div class="block-title">EMVCo</div>
      <ol class="steps">
        <li><strong>3DS 2.x specifications</strong><p>Challenge and frictionless authentication flows. Cardholder authentication standards. Message format and protocol specifications. Wibmo ACS certified.</p></li>
        <li><strong>Tokenisation specifications</strong><p>Token format and lifecycle defined. Token requestor ID requirements. Token assurance levels. Wibmo Token Hub implements EMVCo standards.</p></li>
        <li><strong>Secure Remote Commerce</strong><p>Click to Pay framework. Guest checkout flows. Network-agnostic checkout. Wibmo construct is compatible with SRC principles.</p></li>
      </ol>
    </div>
  </section>

  <section class="section-body">
    <div class="wrap">
      <div class="block-title">Network rules</div>
      <ol class="steps">
        <li><strong>Visa Token Service</strong><p>Token provisioning via VTS. Token lifecycle management — suspend, resume, delete. Token requestor requirements and certification. Wibmo certified as a VTS Token Service Provider.</p></li>
        <li><strong>Mastercard Digital Enablement Service</strong><p>Token provisioning flow via MDES. Lifecycle notifications. Token requestor onboarding. Wibmo integrated with MDES.</p></li>
        <li><strong>RuPay Tokenisation via NPCI</strong><p>India-specific tokenisation framework. UPI and card integration. Issuer and acquirer requirements. Wibmo supports RuPay tokenisation via NPCI certification.</p></li>
      </ol>
    </div>
  </section>

  <section class="section-body">
    <div class="wrap">
      <div class="block-title">PCI DSS</div>
      <ol class="steps">
        <li><strong>Token storage requirements</strong><p>Token versus PAN treatment in security controls. Token vault requirements. Key management and encryption. Wibmo infrastructure PCI DSS Level 1 certified.</p></li>
        <li><strong>Secure transmission</strong><p>TLS 1.2 or higher required. Certificate management. API security — authentication, authorisation, rate limiting. Wibmo APIs follow PCI DSS transmission standards.</p></li>
      </ol>
    </div>
  </section>

  <nav class="pager">
    <a href="07-outcomes.html"><span class="pn">← Previous</span><span class="pt">07 · What each party gets</span></a>
    <a class="next" href="09-beyond.html"><span class="pn">Next →</span><span class="pt">09 · What this becomes</span></a>
  </nav>
</main>
<script src="shared.js"></script>
</body>
</html>
EOS08

# ============================================================
# 09-beyond.html
# ============================================================
cat > 09-beyond.html << 'EOS09'
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>09 · What this becomes — Wibmo App</title>
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
<link rel="stylesheet" href="shared.css">
</head>
<body data-section="09">
<nav class="sidebar" aria-label="Sections">
  <a class="brand" href="index.html"><span class="brand-kicker">Wibmo</span><span class="brand-name">Wibmo App</span></a>
  <ol class="nav-list">
    <li><a href="01-summary.html" data-section="01"><span class="n">01</span>Summary</a></li>
    <li><a href="02-problem.html" data-section="02"><span class="n">02</span>The problem</a></li>
    <li><a href="03-insight.html" data-section="03"><span class="n">03</span>The insight</a></li>
    <li><a href="04-product.html" data-section="04"><span class="n">04</span>The product</a></li>
    <li><a href="05-experience.html" data-section="05"><span class="n">05</span>The experience</a></li>
    <li><a href="06-why-wibmo.html" data-section="06"><span class="n">06</span>Why Wibmo</a></li>
    <li><a href="07-outcomes.html" data-section="07"><span class="n">07</span>What each party gets</a></li>
    <li><a href="08-foundation.html" data-section="08"><span class="n">08</span>The foundation</a></li>
    <li><a href="09-beyond.html" data-section="09"><span class="n">09</span>What this becomes</a></li>
    <li><a href="10-validation.html" data-section="10"><span class="n">10</span>What has to be true</a></li>
    <li><a href="11-references.html" data-section="11"><span class="n">11</span>References</a></li>
  </ol>
  <div class="nav-foot">Draft · December 2026</div>
</nav>

<main class="main">
  <header class="page-hero">
    <div class="wrap">
      <div class="page-kicker">09 — What this becomes</div>
      <h1>The same capability extends.</h1>
      <p class="page-lead">Card payments are the entry point. The same authentication and orchestration layer works for any consequential action.</p>
    </div>
  </header>

  <section class="section-body">
    <div class="wrap">
      <div class="block-title">Core capabilities being built</div>
      <div class="cards g2">
        <div class="card"><h4>Verified identity layer</h4><p>KYC verified once via bank. Identity consolidated across banks. Reusable for insurance, telecom, travel, government services. SIM and Network Authentication based login — no username, no password.</p></div>
        <div class="card"><h4>Device trust</h4><p>Device binding to verified identity. Biometric authentication. Device integrity checks — rooted, jailbroken, debugger-attached detection. Trusted device registry.</p></div>
        <div class="card"><h4>Real-time decisioning</h4><p>Context-aware recommendations. Risk-based authentication. Multi-factor orchestration across biometric, device, SIM and network.</p></div>
        <div class="card"><h4>Multi-party orchestration</h4><p>Bank to PA to merchant to user — real-time data exchange. Consent management. Data minimisation. Per-request scoping.</p></div>
      </div>
    </div>
  </section>

  <section class="section-body">
    <div class="wrap">
      <div class="block-title">Applications beyond card payments</div>
      <div class="cards g2">
        <div class="card soft"><h4>Account opening and KYC</h4><p>Identity verified once via first bank. Subsequent banks reuse verification. Instant account opening. Multi-bank linking in a single app.</p></div>
        <div class="card soft"><h4>High-value transfers</h4><p>Biometric approval for large amounts. Multi-party authorisation — maker and checker both use the same app. Real-time fraud checks before approval.</p></div>
        <div class="card soft"><h4>Subscription management</h4><p>One-time biometric approval for recurring setup. All subscriptions visible in a single dashboard. Real-time cancellation across services.</p></div>
        <div class="card soft"><h4>Enterprise access control</h4><p>Enterprise MFA uses the same app as card payments. Single biometric for office login, VPN, system access. IT admin dashboard for employee device management.</p></div>
        <div class="card soft"><h4>Insurance and claims</h4><p>Identity verification reused from banking. Policy purchase with biometric approval. Nominee changes instant. Claims submission with biometric — faster processing.</p></div>
        <div class="card soft"><h4>Telecom services</h4><p>SIM or eSIM replacement with biometric approval. Number port-out verified via device-bound identity. Account recovery via trusted device.</p></div>
      </div>
    </div>
  </section>

  <nav class="pager">
    <a href="08-foundation.html"><span class="pn">← Previous</span><span class="pt">08 · The foundation</span></a>
    <a class="next" href="10-validation.html"><span class="pn">Next →</span><span class="pt">10 · What has to be true</span></a>
  </nav>
</main>
<script src="shared.js"></script>
</body>
</html>
EOS09

# ============================================================
# 10-validation.html
# ============================================================
cat > 10-validation.html << 'EOS10'
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>10 · What has to be true — Wibmo App</title>
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
<link rel="stylesheet" href="shared.css">
</head>
<body data-section="10">
<nav class="sidebar" aria-label="Sections">
  <a class="brand" href="index.html"><span class="brand-kicker">Wibmo</span><span class="brand-name">Wibmo App</span></a>
  <ol class="nav-list">
    <li><a href="01-summary.html" data-section="01"><span class="n">01</span>Summary</a></li>
    <li><a href="02-problem.html" data-section="02"><span class="n">02</span>The problem</a></li>
    <li><a href="03-insight.html" data-section="03"><span class="n">03</span>The insight</a></li>
    <li><a href="04-product.html" data-section="04"><span class="n">04</span>The product</a></li>
    <li><a href="05-experience.html" data-section="05"><span class="n">05</span>The experience</a></li>
    <li><a href="06-why-wibmo.html" data-section="06"><span class="n">06</span>Why Wibmo</a></li>
    <li><a href="07-outcomes.html" data-section="07"><span class="n">07</span>What each party gets</a></li>
    <li><a href="08-foundation.html" data-section="08"><span class="n">08</span>The foundation</a></li>
    <li><a href="09-beyond.html" data-section="09"><span class="n">09</span>What this becomes</a></li>
    <li><a href="10-validation.html" data-section="10"><span class="n">10</span>What has to be true</a></li>
    <li><a href="11-references.html" data-section="11"><span class="n">11</span>References</a></li>
  </ol>
  <div class="nav-foot">Draft · December 2026</div>
</nav>

<main class="main">
  <header class="page-hero">
    <div class="wrap">
      <div class="page-kicker">10 — What has to be true</div>
      <h1>The proof points that determine whether this is real.</h1>
      <p class="page-lead">Not a feature list. Not a roadmap. The specific things that must be true before the next investment.</p>
    </div>
  </header>

  <section class="section-body">
    <div class="wrap">
      <div class="block-title">Technical validation</div>
      <ol class="steps">
        <li><strong>PA integration operational</strong><p>Deep link working — Android app detection, iOS universal links. Transaction context passing accurate. Authorisation response handling tested. At least one PA live and processing transactions.</p></li>
        <li><strong>Network certifications complete and active</strong><p>Visa Token Service Provider certification valid. Mastercard MDES integration live. RuPay tokenisation operational. All three networks processing production transactions.</p></li>
        <li><strong>Real-time card data retrieval working</strong><p>Card limits pulled correctly per card. Card controls accurate. Active offers fetched for the transaction merchant. Reward points and value calculated correctly. Response time under 500ms.</p></li>
        <li><strong>Device detection reliable</strong><p>Android app installed detection working. iOS universal links configured and tested. Fallback to browser when app not installed. Deep link handling across Android and iOS versions.</p></li>
      </ol>
    </div>
  </section>

  <section class="section-body">
    <div class="wrap">
      <div class="block-title">Commercial validation</div>
      <ol class="steps">
        <li><strong>Bank committed to card push</strong><p>At least one issuer agrees to auto-provision cards when issued. API integration between bank core banking and Wibmo operational. Commercial terms agreed — provisioning, tokenisation, authentication fees. Volume commitment defined.</p></li>
        <li><strong>PA committed to integration</strong><p>At least one PA agrees to add "Wibmo Pay" option. Integration timeline defined. Commercial terms agreed. PA merchant volume projection provided.</p></li>
        <li><strong>Pricing acceptable to all parties</strong><p>Bank accepts Wibmo fees versus benefits. PA accepts Wibmo fees versus benefits. Merchant sees zero-cost benefit. Revenue share clearly defined per transaction.</p></li>
        <li><strong>Revenue share clearly defined</strong><p>Who earns what per transaction documented. Interchange remains with issuer. PA fee remains with PA. Wibmo fees separated. Settlement process defined.</p></li>
      </ol>
    </div>
  </section>

  <section class="section-body">
    <div class="wrap">
      <div class="block-title">Regulatory validation</div>
      <ol class="steps">
        <li><strong>RBI compliance confirmed</strong><p>Tokenisation compliance verified — card data not stored, tokens used. Authentication mechanisms approved — biometric as alternative to OTP. Data localisation met. Issuer authorisation documented.</p></li>
        <li><strong>Network approval obtained</strong><p>Visa approves card push and tokenisation model. Mastercard approves integration approach. RuPay via NPCI approves construct. All three confirm compliance with network rules.</p></li>
        <li><strong>Consent framework defined and implemented</strong><p>User consent for bank data access. User consent for PA integration. User consent for biometric use. Consent revocation process implemented.</p></li>
        <li><strong>Data minimisation enforced</strong><p>Only transaction-relevant card data shared per request. No unnecessary data exposed to PA or merchant. User controls which cards and services have access. Audit trail maintained.</p></li>
      </ol>
    </div>
  </section>

  <nav class="pager">
    <a href="09-beyond.html"><span class="pn">← Previous</span><span class="pt">09 · What this becomes</span></a>
    <a class="next" href="11-references.html"><span class="pn">Next →</span><span class="pt">11 · References</span></a>
  </nav>
</main>
<script src="shared.js"></script>
</body>
</html>
EOS10

# ============================================================
# 11-references.html
# ============================================================
cat > 11-references.html << 'EOS11'
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>11 · References — Wibmo App</title>
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
<link rel="stylesheet" href="shared.css">
</head>
<body data-section="11">
<nav class="sidebar" aria-label="Sections">
  <a class="brand" href="index.html"><span class="brand-kicker">Wibmo</span><span class="brand-name">Wibmo App</span></a>
  <ol class="nav-list">
    <li><a href="01-summary.html" data-section="01"><span class="n">01</span>Summary</a></li>
    <li><a href="02-problem.html" data-section="02"><span class="n">02</span>The problem</a></li>
    <li><a href="03-insight.html" data-section="03"><span class="n">03</span>The insight</a></li>
    <li><a href="04-product.html" data-section="04"><span class="n">04</span>The product</a></li>
    <li><a href="05-experience.html" data-section="05"><span class="n">05</span>The experience</a></li>
    <li><a href="06-why-wibmo.html" data-section="06"><span class="n">06</span>Why Wibmo</a></li>
    <li><a href="07-outcomes.html" data-section="07"><span class="n">07</span>What each party gets</a></li>
    <li><a href="08-foundation.html" data-section="08"><span class="n">08</span>The foundation</a></li>
    <li><a href="09-beyond.html" data-section="09"><span class="n">09</span>What this becomes</a></li>
    <li><a href="10-validation.html" data-section="10"><span class="n">10</span>What has to be true</a></li>
    <li><a href="11-references.html" data-section="11"><span class="n">11</span>References</a></li>
  </ol>
  <div class="nav-foot">Draft · December 2026</div>
</nav>

<main class="main">
  <header class="page-hero">
    <div class="wrap">
      <div class="page-kicker">11 — References</div>
      <h1>Sources.</h1>
      <p class="page-lead">Regulations, network specifications and deployment evidence supporting the claims in this document.</p>
    </div>
  </header>

  <section class="section-body">
    <div class="wrap">
      <div class="block-title">Regulatory</div>
      <ol class="steps">
        <li><strong>RBI — Tokenisation of Card Data, 2022</strong><p><a href="https://rbi.org.in/Scripts/NotificationUser.aspx?Id=12070">rbi.org.in/Scripts/NotificationUser.aspx?Id=12070</a></p></li>
        <li><strong>RBI — Authentication Mechanisms for Digital Payment Transactions Directions, 2025</strong><p><a href="https://rbi.org.in/Scripts/NotificationUser.aspx?Id=12898">rbi.org.in/Scripts/NotificationUser.aspx?Id=12898</a></p></li>
      </ol>
    </div>
  </section>

  <section class="section-body">
    <div class="wrap">
      <div class="block-title">Network specifications</div>
      <ol class="steps">
        <li><strong>EMVCo — 3-D Secure Specifications</strong><p><a href="https://www.emvco.com/specifications/">emvco.com/specifications</a></p></li>
        <li><strong>Visa Token Service</strong><p><a href="https://usa.visa.com/products/visa-token-service.html">visa.com/products/visa-token-service</a></p></li>
        <li><strong>Mastercard Digital Enablement Service</strong><p><a href="https://www.mastercard.com/global/en/business/issuers/digital-enablement.html">mastercard.com/digital-enablement</a></p></li>
      </ol>
    </div>
  </section>

  <section class="section-body">
    <div class="wrap">
      <div class="block-title">Wibmo</div>
      <ol class="steps">
        <li><strong>Wibmo product portfolio</strong><p><a href="https://wibmo.com">wibmo.com</a></p></li>
        <li><strong>Wibmo passkey infrastructure</strong><p>Internal documentation — Visa Payment Passkey, Mastercard Payment Passkey, Wibmo Passkey via Tridentity.</p></li>
      </ol>
    </div>
  </section>

  <section class="section-body">
    <div class="wrap">
      <div class="block-title">Market evidence</div>
      <ol class="steps">
        <li><strong>Card activation rates</strong><p>Industry average 40% to 50% activation within 90 days. Digital activation improvements show 70% to 85% when cards are immediately visible and usable. Source: Payment Card Industry reports 2023 to 2024.</p></li>
        <li><strong>Checkout abandonment and conversion rates</strong><p>Industry benchmark 65% to 70% cart-to-payment conversion. Faster authentication and reduced friction improve to 75% to 80%. Source: Baymard Institute Cart Abandonment Statistics 2024.</p></li>
        <li><strong>OTP versus biometric authentication completion</strong><p>OTP 65% to 75% completion. Biometric 90% to 95% completion. Source: FIDO Alliance Authentication Statistics 2024.</p></li>
        <li><strong>Google Wallet India limitations</strong><p>UPI-only, no card support due to TSM infrastructure requirements and per-issuer partnership model. Source: Google Pay India product documentation.</p></li>
        <li><strong>Apple Pay India launch timeline</strong><p>US launch October 2014, India launch 2024. Source: Apple Press Releases.</p></li>
      </ol>
    </div>
  </section>

  <nav class="pager">
    <a href="10-validation.html"><span class="pn">← Previous</span><span class="pt">10 · What has to be true</span></a>
    <a class="next" href="index.html"><span class="pn">Back to →</span><span class="pt">Contents</span></a>
  </nav>
</main>
<script src="shared.js"></script>
</body>
</html>
EOS11

cd ..
zip -r wibmo-app.zip wibmo-app/ > /dev/null
echo ""
echo "Done."
echo "Folder:  wibmo-app/"
echo "Archive: wibmo-app.zip"
echo ""
echo "Open:    open wibmo-app/index.html"