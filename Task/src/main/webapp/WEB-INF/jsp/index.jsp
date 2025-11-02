<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8" />
<meta name="viewport" content="width=device-width, initial-scale=1.0"/>
<title>Credit Card Statement Parser</title>

<style>
/* -------------------------
   Dark Futuristic UI - Clean
   (All backend-related IDs/names unchanged)
   ------------------------- */
:root {
    --bg: #05060b;
    --card: rgba(18,22,40,0.95);
    --muted: #9aa3bf;
    --accent1: #33d6ff;
    --accent2: #7a5cff;
    --glass: rgba(255,255,255,0.03);
    --danger: #ff6b6b;
    --radius: 12px;
    --max-w: 980px;
    --gap: 28px;
    --mono: ui-monospace, SFMono-Regular, Menlo, Monaco, "Roboto Mono", monospace;
}

* { box-sizing: border-box; margin: 0; padding: 0; }
html,body { height: 100%; }
body {
    background: radial-gradient(1200px 600px at 10% 10%, rgba(51,214,255,0.06), transparent 6%),
                radial-gradient(900px 450px at 95% 85%, rgba(122,92,255,0.04), transparent 6%),
                var(--bg);
    color: #eaf0ff;
    font-family: "Inter", system-ui, -apple-system, "Segoe UI", Roboto, "Helvetica Neue", Arial;
    padding: 36px;
    display: flex;
    align-items: center;
    justify-content: center;
}
body::after {
    content: "";
    position: fixed;
    inset: 0;
    background-image:
        linear-gradient(transparent 95%, rgba(255,255,255,0.01) 95%),
        linear-gradient(90deg, transparent 95%, rgba(255,255,255,0.01) 95%);
    background-size: 120px 120px;
    pointer-events: none;
    mix-blend-mode: overlay;
}

.app {
    width: 100%;
    max-width: var(--max-w);
    display: grid;
    grid-template-columns: 1fr 420px;
    gap: var(--gap);
    align-items: start;
}

.panel-info {
    background: linear-gradient(180deg, rgba(255,255,255,0.02), transparent);
    border-radius: var(--radius);
    padding: 34px;
    border: 1px solid rgba(255,255,255,0.04);
    box-shadow: 0 10px 40px rgba(2,6,23,0.6), 0 0 40px rgba(50,50,80,0.05) inset;
    position: relative;
    overflow: hidden;
}

.logo {
    display: inline-grid;
    grid-auto-flow: column;
    gap: 14px;
    align-items: center;
}
.logo-mark {
    width: 62px; height: 62px;
    display: grid;
    place-items: center;
    border-radius: 12px;
    background: linear-gradient(135deg, rgba(51,214,255,0.12), rgba(122,92,255,0.09));
    border: 1px solid rgba(51,214,255,0.12);
    font-size: 26px;
}
.h1 { font-size: 28px; font-weight: 700; color: #fff; margin-top: 16px; }
.muted { color: var(--muted); margin-top: 12px; font-size: 14px; line-height: 1.6; }

/* 👇 Hiding feature chips & upload paragraph */
.features,
.panel-info > .muted:last-of-type {
    display: none !important;
}

/* rest of styles unchanged... */
.panel-form {
    background: linear-gradient(180deg, rgba(255,255,255,0.02), rgba(255,255,255,0.01));
    border-radius: 14px;
    padding: 26px;
    border: 1px solid rgba(255,255,255,0.035);
    box-shadow: 0 20px 60px rgba(2,6,23,0.65);
}
.error {
    background: rgba(255,91,91,0.06);
    border: 1px solid rgba(255,91,91,0.12);
    color: var(--danger);
    padding: 12px 14px;
    border-radius: 10px;
    margin-bottom: 16px;
    font-weight: 600;
}
.upload { border: 1px dashed rgba(255,255,255,0.04); padding: 18px; border-radius: 12px; }
.btn { background: linear-gradient(90deg, var(--accent1), var(--accent2)); color:#05060b; font-weight:800; border:none; padding:12px 14px; border-radius:10px; cursor:pointer; }
.secondary { background: transparent; border: 1px solid rgba(255,255,255,0.03); color: var(--muted); font-weight:700; border-radius:10px; padding:10px 12px; }
.banks { margin-top:20px; font-size:12px; color: var(--muted); }
.bank { border:1px solid rgba(255,255,255,0.03); padding:8px 12px; border-radius:999px; }
@media (max-width:980px){ .app{ grid-template-columns:1fr; max-width:720px; } .panel-info{order:2;} .panel-form{order:1;} }
</style>
</head>

<body>
<div class="app">
  <!-- LEFT PANEL -->
  <aside class="panel-info">
      <div class="logo">
          <div class="logo-mark">💳</div>
          <div>
              <div style="font-size:13px;color:var(--muted);font-weight:800">Statement Parser</div>
              <div class="muted" style="margin-top:6px">Securely extract transactions & billing info from PDF statements.</div>
          </div>
      </div>

      <!-- <h3 class="h1">Fast. Private. Futuristic.</h3> -->

      <!-- These below remain in HTML but are hidden by CSS -->
      <div class="features">
          <div class="chip"><b>AI</b> Extraction</div>
          <div class="chip"><b>Multi-Bank</b> Support</div>
          <div class="chip"><b>Pwd</b> Protected PDFs</div>
          <div class="chip"><b>CSV</b> & JSON</div>
      </div>

      <div class="muted">
          Upload your PDF on the right. The parser reads statement structure and extracts key fields (transactions, last4, billing cycle, due date, total).
      </div>
  </aside>

  <!-- RIGHT PANEL -->
  <section class="panel-form">
    <div class="form-title">
      <h2>Upload Statement</h2>
      <p style="font-size:12px;color:var(--muted)">Supported: PDF (password-protected)</p>
    </div>

    <c:if test="${not empty error}">
      <div class="error">Error: ${error}</div>
    </c:if>

    <form action="/upload" method="post" enctype="multipart/form-data">
      <div class="upload">
        <div>
          <strong>Click or drop PDF here</strong>
          <div class="muted" style="font-size:13px">Drag & drop or browse your statement</div>
        </div>
        <input type="file" name="file" accept=".pdf" required style="width:100%;margin-top:8px">
      </div>

      <div class="field">
        <label for="password">PDF Password</label>
        <input type="password" name="password" id="password" placeholder="Enter password" required>
      </div>

      <div style="display:flex;gap:12px;">
        <button type="submit" class="btn">🚀 Parse</button>
        <button type="reset" class="secondary">Reset</button>
      </div>

      <div class="banks">
        <div style="font-weight:800;color:#fff;">Supported Banks</div>
        <div class="bank-list">
          <span class="bank">HDFC</span>
          <span class="bank">ICICI</span>
          <span class="bank">SBI</span>
          <span class="bank">Axis</span>
          <span class="bank">BoB</span>
        </div>
      </div>
    </form>
  </section>
</div>
</body>
</html>