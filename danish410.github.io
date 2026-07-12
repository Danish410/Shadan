<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<meta http-equiv="Content-Security-Policy" content="default-src 'self'; style-src 'self' 'unsafe-inline' https://fonts.googleapis.com; font-src https://fonts.gstatic.com; script-src 'self' 'unsafe-inline'; img-src 'self' data:; connect-src 'self' https://formspree.io; object-src 'none'; base-uri 'self'; form-action 'self' https://formspree.io; frame-ancestors 'none';">
<meta http-equiv="X-Content-Type-Options" content="nosniff">
<meta http-equiv="Referrer-Policy" content="strict-origin-when-cross-origin">
<title>RS Developers — Shadan | Web &amp; App Development</title>
<meta name="description" content="RS Developers, led by Shadan, builds secure, fast web and mobile applications.">
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Space+Grotesk:wght@400;500;600;700&family=Inter:wght@400;500;600&family=JetBrains+Mono:wght@400;500;600&display=swap" rel="stylesheet">
<style>
  :root{
    --bg:#0F1420;
    --surface:#171E2E;
    --surface-2:#1E273B;
    --border:#2A3550;
    --text:#E8ECF4;
    --text-dim:#9AA7C2;
    --amber:#E8A33D;
    --amber-dim:#8A6423;
    --teal:#3FBAC2;
    --danger:#E5576B;
    --ok:#4FBF7A;
    --radius:10px;
    --display:'Space Grotesk', sans-serif;
    --body:'Inter', sans-serif;
    --mono:'JetBrains Mono', monospace;
    --shadow-sm:0 2px 8px rgba(0,0,0,0.25);
    --shadow-md:0 12px 28px -8px rgba(0,0,0,0.45);
    --shadow-lg:0 30px 60px -20px rgba(0,0,0,0.6);
    --glow-amber:0 0 0 1px rgba(232,163,61,0.15), 0 8px 24px rgba(232,163,61,0.12);
  }
  *{box-sizing:border-box; margin:0; padding:0;}
  html{scroll-behavior:smooth;}
  body{
    background:
      radial-gradient(ellipse 900px 500px at 15% -5%, rgba(63,186,194,0.10), transparent 60%),
      radial-gradient(ellipse 700px 500px at 90% 10%, rgba(232,163,61,0.08), transparent 55%),
      var(--bg);
    color:var(--text);
    font-family:var(--body);
    line-height:1.6;
    overflow-x:hidden;
    position:relative;
  }
  /* subtle film-grain texture for depth */
  body::before{
    content:'';
    position:fixed; inset:0; z-index:0; pointer-events:none;
    opacity:0.035; mix-blend-mode:overlay;
    background-image:url("data:image/svg+xml;utf8,<svg xmlns='http://www.w3.org/2000/svg' width='140' height='140'><filter id='n'><feTurbulence type='fractalNoise' baseFrequency='0.9' numOctaves='2' stitchTiles='stitch'/></filter><rect width='100%25' height='100%25' filter='url(%23n)'/></svg>");
  }
  header, main, footer{position:relative; z-index:1;}
  a{color:inherit;}
  img{max-width:100%;display:block;}
  .wrap{max-width:1120px;margin:0 auto;padding:0 24px;}

  /* focus visibility */
  a:focus-visible, button:focus-visible, input:focus-visible, textarea:focus-visible{
    outline:2px solid var(--teal);
    outline-offset:3px;
  }

  @media (prefers-reduced-motion: reduce){
    *{animation-duration:0.001ms !important; animation-iteration-count:1 !important; transition-duration:0.001ms !important; scroll-behavior:auto !important;}
  }

  /* NAV */
  header{
    position:sticky; top:0; z-index:50;
    background:rgba(15,20,32,0.85);
    backdrop-filter:blur(10px);
    border-bottom:1px solid var(--border);
  }
  nav{
    display:flex; align-items:center; justify-content:space-between;
    padding:18px 24px; max-width:1120px; margin:0 auto;
  }
  .logo{
    font-family:var(--mono); font-weight:600; font-size:15px;
    display:flex; align-items:center; gap:8px; letter-spacing:0.02em;
  }
  .logo .bracket{color:var(--amber);}
  .navlinks{display:flex; gap:32px; list-style:none;}
  .navlinks a{
    font-size:14px; color:var(--text-dim); text-decoration:none;
    transition:color .15s ease;
  }
  .navlinks a:hover{color:var(--text);}
  .nav-cta{
    font-family:var(--mono); font-size:13px; padding:9px 16px;
    background:var(--amber); color:#1a1206; border-radius:6px;
    text-decoration:none; font-weight:600;
    transition:transform .15s ease, box-shadow .15s ease;
  }
  .nav-cta:hover{transform:translateY(-1px); box-shadow:0 6px 18px rgba(232,163,61,0.25);}
  .navtoggle{
    display:none; background:transparent; border:1px solid var(--border);
    border-radius:6px; width:38px; height:38px; cursor:pointer;
    align-items:center; justify-content:center; flex-direction:column; gap:4px;
  }
  .navtoggle span{width:16px; height:2px; background:var(--text); transition:transform .2s ease, opacity .2s ease;}
  .navtoggle.open span:nth-child(1){transform:translateY(6px) rotate(45deg);}
  .navtoggle.open span:nth-child(2){opacity:0;}
  .navtoggle.open span:nth-child(3){transform:translateY(-6px) rotate(-45deg);}
  .mobile-menu{
    display:none; flex-direction:column; gap:2px; padding:8px 24px 20px;
    border-top:1px solid var(--border); background:var(--surface);
  }
  .mobile-menu.open{display:flex;}
  .mobile-menu a{
    padding:12px 0; font-size:15px; color:var(--text-dim); text-decoration:none;
    border-bottom:1px solid var(--border);
  }
  .mobile-menu a:last-child{border-bottom:none;}

  /* HERO */
  .hero{
    padding:88px 0 96px;
    display:grid; grid-template-columns:1fr 1fr; gap:56px; align-items:center;
  }
  .eyebrow{
    font-family:var(--mono); font-size:12.5px; color:var(--teal);
    text-transform:uppercase; letter-spacing:0.12em; margin-bottom:18px;
    display:flex; align-items:center; gap:10px;
  }
  .eyebrow::before{
    content:''; width:8px; height:8px; border-radius:50%;
    background:var(--ok); box-shadow:0 0 0 3px rgba(79,191,122,0.2);
  }
  h1{
    font-family:var(--display); font-size:clamp(34px,4.6vw,52px);
    font-weight:700; line-height:1.08; letter-spacing:-0.01em;
    margin-bottom:20px;
  }
  h1 .accent{color:var(--amber);}
  .hero p.lead{
    color:var(--text-dim); font-size:17px; max-width:44ch; margin-bottom:32px;
  }
  .hero-actions{display:flex; gap:14px; flex-wrap:wrap;}
  .btn-primary{
    font-family:var(--mono); font-weight:600; font-size:14px;
    background:linear-gradient(180deg, #F0B458, var(--amber));
    color:#1a1206; padding:14px 24px;
    border-radius:6px; text-decoration:none; border:none; cursor:pointer;
    box-shadow:inset 0 1px 0 rgba(255,255,255,0.35), 0 4px 14px rgba(232,163,61,0.18);
    transition:transform .15s ease, box-shadow .15s ease;
  }
  .btn-primary:hover{transform:translateY(-2px); box-shadow:inset 0 1px 0 rgba(255,255,255,0.35), 0 10px 24px rgba(232,163,61,0.32);}
  .btn-primary:active{transform:translateY(0); box-shadow:inset 0 1px 4px rgba(0,0,0,0.25);}
  .btn-primary:disabled{opacity:0.65; cursor:not-allowed; transform:none;}
  .btn-ghost{
    font-family:var(--mono); font-weight:500; font-size:14px;
    background:transparent; color:var(--text); padding:14px 24px;
    border-radius:6px; text-decoration:none; border:1px solid var(--border);
    transition:border-color .15s ease, background .15s ease;
  }
  .btn-ghost:hover{border-color:var(--teal); background:rgba(63,186,194,0.06);}

  /* terminal */
  .terminal{
    background:var(--surface); border:1px solid var(--border); border-radius:var(--radius);
    overflow:hidden; box-shadow:var(--shadow-lg), 0 0 0 1px rgba(255,255,255,0.02) inset;
    position:relative;
  }
  .terminal::after{
    content:''; position:absolute; inset:0; border-radius:var(--radius);
    background:linear-gradient(180deg, rgba(255,255,255,0.04), transparent 30%);
    pointer-events:none;
  }
  .term-bar{
    display:flex; align-items:center; gap:8px; padding:12px 16px;
    background:var(--surface-2); border-bottom:1px solid var(--border);
  }
  .term-dot{width:10px; height:10px; border-radius:50%;}
  .term-bar span:nth-child(1){background:#E5576B;}
  .term-bar span:nth-child(2){background:#E8A33D;}
  .term-bar span:nth-child(3){background:#4FBF7A;}
  .term-title{
    font-family:var(--mono); font-size:12px; color:var(--text-dim);
    margin-left:8px;
  }
  .term-body{
    padding:22px 20px; font-family:var(--mono); font-size:13.5px;
    min-height:230px; color:#C8D2E8;
  }
  .term-line{margin-bottom:10px; opacity:0; animation:reveal .3s ease forwards;}
  .term-line .prompt{color:var(--teal); margin-right:8px;}
  .term-line .ok{color:var(--ok);}
  .term-line .comment{color:var(--text-dim);}
  .cursor{
    display:inline-block; width:7px; height:15px; background:var(--amber);
    animation:blink 1s step-end infinite; vertical-align:text-bottom; margin-left:3px;
  }
  @keyframes reveal{to{opacity:1;}}
  @keyframes blink{50%{opacity:0;}}

  section{padding:88px 0;}
  .section-head{margin-bottom:48px; max-width:60ch;}

  /* scroll reveal */
  .reveal{opacity:0; transform:translateY(18px); transition:opacity .6s ease, transform .6s ease;}
  .reveal.in-view{opacity:1; transform:translateY(0);}

  /* stats strip */
  .stats-strip{
    display:grid; grid-template-columns:repeat(4,1fr); gap:1px;
    background:var(--border); border:1px solid var(--border); border-radius:var(--radius);
    overflow:hidden;
  }
  .stat-cell{
    background:var(--surface); padding:26px 20px; text-align:center;
  }
  .stat-num{
    font-family:var(--display); font-size:clamp(24px,3vw,32px); font-weight:700; color:var(--amber);
    display:block; margin-bottom:6px;
  }
  .stat-label{
    font-family:var(--mono); font-size:12px; color:var(--text-dim);
    text-transform:uppercase; letter-spacing:0.06em;
  }
  .kicker{
    font-family:var(--mono); font-size:12.5px; color:var(--amber);
    text-transform:uppercase; letter-spacing:0.1em; margin-bottom:12px;
  }
  h2{
    font-family:var(--display); font-size:clamp(26px,3.2vw,36px);
    font-weight:600; letter-spacing:-0.01em; margin-bottom:14px;
  }
  .section-head p{color:var(--text-dim); font-size:16px;}

  /* services */
  .grid-3{display:grid; grid-template-columns:repeat(3,1fr); gap:20px;}
  .card{
    background:linear-gradient(180deg, var(--surface), var(--surface-2));
    border:1px solid var(--border); border-radius:var(--radius);
    padding:28px; box-shadow:var(--shadow-sm);
    transition:border-color .2s ease, transform .2s ease, box-shadow .2s ease;
  }
  .card:hover{border-color:var(--teal); transform:translateY(-4px); box-shadow:var(--shadow-md);}
  .card .icon{
    width:40px; height:40px; border-radius:8px;
    background:linear-gradient(145deg, var(--surface-2), var(--bg));
    box-shadow:inset 0 1px 0 rgba(255,255,255,0.05), 0 2px 6px rgba(0,0,0,0.3);
    display:flex; align-items:center; justify-content:center; margin-bottom:18px;
    color:var(--amber); font-family:var(--mono); font-weight:700;
  }
  .card h3{font-family:var(--display); font-size:18px; margin-bottom:10px; font-weight:600;}
  .card p{color:var(--text-dim); font-size:14.5px;}

  /* security section */
  .security{
    background:var(--surface); border-top:1px solid var(--border); border-bottom:1px solid var(--border);
  }
  .sec-grid{display:grid; grid-template-columns:1fr 1fr; gap:14px;}
  .sec-item{
    display:flex; gap:14px; align-items:flex-start;
    padding:18px; border:1px solid var(--border); border-radius:8px;
    background:var(--bg);
  }
  .sec-check{
    flex-shrink:0; width:22px; height:22px; border-radius:5px;
    background:rgba(79,191,122,0.15); color:var(--ok);
    display:flex; align-items:center; justify-content:center;
    font-size:13px; font-weight:700; margin-top:2px;
  }
  .sec-item h4{font-size:14.5px; font-weight:600; margin-bottom:4px; font-family:var(--body);}
  .sec-item p{font-size:13.5px; color:var(--text-dim);}

  /* work */
  .work-grid{display:grid; grid-template-columns:repeat(3,1fr); gap:22px;}
  .work-card{
    display:block; text-decoration:none; color:inherit;
    background:var(--surface); border:1px solid var(--border); border-radius:var(--radius);
    overflow:hidden; box-shadow:var(--shadow-sm);
    transition:transform .25s ease, box-shadow .25s ease, border-color .25s ease;
  }
  .work-card:hover{transform:translateY(-5px); box-shadow:var(--shadow-md); border-color:var(--teal);}
  .mockup{
    aspect-ratio:16/10; position:relative; overflow:hidden;
    border-bottom:1px solid var(--border);
  }
  .mockup-chrome{
    display:flex; align-items:center; gap:6px; padding:8px 10px;
    background:var(--surface-2); border-bottom:1px solid var(--border);
  }
  .mockup-chrome span{width:7px; height:7px; border-radius:50%; background:var(--border);}
  .mockup-screen{
    height:calc(100% - 30px); padding:14px; display:flex; flex-direction:column; gap:8px;
  }
  .mockup-bar{height:9px; border-radius:3px; background:rgba(255,255,255,0.08);}
  .mockup-block{border-radius:6px; flex:1; background:rgba(255,255,255,0.04);}
  .mockup-row{display:flex; gap:8px; flex:1;}
  .work-body{padding:20px 22px;}
  .work-num{font-family:var(--mono); color:var(--text-dim); font-size:12px;}
  .work-name{font-family:var(--display); font-size:18px; font-weight:600; margin:6px 0 6px;}
  .work-tags{font-family:var(--mono); font-size:11.5px; color:var(--teal);}

  /* contact */
  .contact-grid{display:grid; grid-template-columns:1fr 1fr; gap:56px;}
  .form-group{margin-bottom:18px;}
  label{
    display:block; font-family:var(--mono); font-size:12.5px; color:var(--text-dim);
    text-transform:uppercase; letter-spacing:0.06em; margin-bottom:8px;
  }
  input, textarea{
    width:100%; background:var(--surface); border:1px solid var(--border);
    border-radius:6px; padding:13px 14px; color:var(--text); font-family:var(--body);
    font-size:14.5px; transition:border-color .15s ease;
  }
  input:focus, textarea:focus{border-color:var(--teal);}
  textarea{resize:vertical; min-height:110px;}
  .error-msg{
    font-size:12.5px; color:var(--danger); margin-top:6px; min-height:16px;
    font-family:var(--mono);
  }
  .honeypot{position:absolute; left:-9999px; width:1px; height:1px; overflow:hidden;}
  .form-status{
    font-family:var(--mono); font-size:13.5px; margin-top:16px; padding:12px 14px;
    border-radius:6px; display:none;
  }
  .form-status.show{display:block;}
  .form-status.success{background:rgba(79,191,122,0.1); color:var(--ok); border:1px solid rgba(79,191,122,0.3);}
  .form-status.fail{background:rgba(229,87,107,0.1); color:var(--danger); border:1px solid rgba(229,87,107,0.3);}

  .contact-info{display:flex; flex-direction:column; gap:24px;}
  .info-block h4{font-family:var(--mono); font-size:12.5px; color:var(--amber); text-transform:uppercase; letter-spacing:0.08em; margin-bottom:8px;}
  .info-block p, .info-block a{color:var(--text-dim); font-size:15px; text-decoration:none;}
  .info-block a:hover{color:var(--teal);}

  footer{
    border-top:1px solid var(--border); padding:32px 0;
  }
  .footer-row{
    display:flex; justify-content:space-between; align-items:center; flex-wrap:wrap; gap:12px;
  }
  .footer-copy{
    font-family:var(--mono); font-size:13px; color:var(--text-dim);
  }
  .footer-copy .brand{color:var(--amber); font-weight:600;}
  .footer-links{display:flex; gap:20px; list-style:none;}
  .footer-links a{font-size:13px; color:var(--text-dim); text-decoration:none;}
  .footer-links a:hover{color:var(--text);}

  @media (max-width:860px){
    .navlinks{display:none;}
    .navtoggle{display:flex;}
    .nav-cta{display:none;}
    .hero{grid-template-columns:1fr; padding:56px 0 64px;}
    .grid-3{grid-template-columns:1fr;}
    .sec-grid{grid-template-columns:1fr;}
    .contact-grid{grid-template-columns:1fr; gap:36px;}
    .work-grid{grid-template-columns:1fr;}
    .stats-strip{grid-template-columns:repeat(2,1fr) !important;}
  }
</style>
</head>
<body>

<header>
  <nav>
    <div class="logo"><span class="bracket">&lt;</span>RS<span class="bracket">/</span>Developers<span class="bracket">&gt;</span></div>
    <ul class="navlinks">
      <li><a href="#work">Work</a></li>
      <li><a href="#services">Services</a></li>
      <li><a href="#security">Security</a></li>
      <li><a href="#contact">Contact</a></li>
    </ul>
    <a href="#contact" class="nav-cta">Start a project</a>
    <button class="navtoggle" id="navToggle" aria-label="Toggle menu" aria-expanded="false" aria-controls="mobileMenu">
      <span></span><span></span><span></span>
    </button>
  </nav>
  <div class="mobile-menu" id="mobileMenu">
    <a href="#work">Work</a>
    <a href="#services">Services</a>
    <a href="#security">Security</a>
    <a href="#contact">Contact</a>
  </div>
</header>

<main>
  <section class="hero wrap">
    <div>
      <div class="eyebrow">Available for new projects</div>
      <h1>Web &amp; app builds<br>that ship <span class="accent">secure</span> by default.</h1>
      <p class="lead">I'm Shadan, founder of RS Developers. I design and build fast, production-ready websites and applications — with security treated as a first-class feature, not an afterthought.</p>
      <div class="hero-actions">
        <a href="#contact" class="btn-primary">Get a quote</a>
        <a href="#work" class="btn-ghost">See recent work</a>
      </div>
    </div>
    <div class="terminal" aria-hidden="true">
      <div class="term-bar">
        <span class="term-dot"></span><span class="term-dot"></span><span class="term-dot"></span>
        <span class="term-title">rs-developers — zsh</span>
      </div>
      <div class="term-body" id="termBody"></div>
    </div>
  </section>

  <div class="wrap">
    <div class="stats-strip reveal">
      <div class="stat-cell"><span class="stat-num">1–2d</span><span class="stat-label">Reply time</span></div>
      <div class="stat-cell"><span class="stat-num">100%</span><span class="stat-label">HTTPS by default</span></div>
      <div class="stat-cell"><span class="stat-num">A+</span><span class="stat-label">Target security grade</span></div>
      <div class="stat-cell"><span class="stat-num">24/7</span><span class="stat-label">Uptime monitoring</span></div>
    </div>
  </div>

  <section id="services" class="wrap">
    <div class="section-head reveal">
      <div class="kicker">Services</div>
      <h2>What I build</h2>
      <p>End-to-end delivery — from first wireframe to a monitored, hardened production deploy.</p>
    </div>
    <div class="grid-3">
      <div class="card reveal">
        <div class="icon">01</div>
        <h3>Websites &amp; web apps</h3>
        <p>Marketing sites, dashboards, and full-stack applications built for speed, SEO, and reliability.</p>
      </div>
      <div class="card reveal">
        <div class="icon">02</div>
        <h3>Mobile apps</h3>
        <p>Cross-platform apps with native performance, clean architecture, and offline-first thinking.</p>
      </div>
      <div class="card reveal">
        <div class="icon">03</div>
        <h3>Security hardening</h3>
        <p>Audits, secure auth flows, encrypted data handling, and ongoing patching for existing products.</p>
      </div>
    </div>
  </section>

  <section id="security" class="security">
    <div class="wrap">
      <div class="section-head reveal">
        <div class="kicker">How I build</div>
        <h2>Security is built in, not bolted on</h2>
        <p>Every project ships with these baseline protections. This page itself follows the same rules.</p>
      </div>
      <div class="sec-grid">
        <div class="sec-item reveal">
          <div class="sec-check">✓</div>
          <div><h4>Content Security Policy</h4><p>Strict CSP headers limit which scripts and resources can run, blocking most injection attacks.</p></div>
        </div>
        <div class="sec-item reveal">
          <div class="sec-check">✓</div>
          <div><h4>Input validation, client &amp; server</h4><p>Every form is validated on both ends — never trusting the browser alone.</p></div>
        </div>
        <div class="sec-item reveal">
          <div class="sec-check">✓</div>
          <div><h4>HTTPS &amp; secure headers</h4><p>Enforced TLS, HSTS, X-Content-Type-Options, and a locked-down referrer policy.</p></div>
        </div>
        <div class="sec-item r
