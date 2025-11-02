<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Statement Parse Results</title>

  <style>
    @import url('https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap');

    :root {
      --bg: #0c0f1f;
      --card-bg: #14182b;
      --border: #1e2340;
      --neon-cyan: #00eaff;
      --neon-purple: #b77fff;
      --text-primary: #ffffff;
      --text-secondary: #98a0b3;
      --shadow: 0 8px 25px rgba(0,0,0,0.4);
      --radius: 16px;
    }

    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
      font-family: 'Inter', sans-serif;
    }

    body {
      background: var(--bg);
      color: var(--text-primary);
      min-height: 100vh;
      display: flex;
      flex-direction: column;
      align-items: center;
      padding: 50px 20px;
    }

    .container {
      width: 100%;
      max-width: 1100px;
    }

    header {
      text-align: center;
      margin-bottom: 40px;
    }

    header h1 {
      font-size: 2.2em;
      font-weight: 700;
      background: linear-gradient(135deg, var(--neon-cyan), var(--neon-purple));
      -webkit-background-clip: text;
      -webkit-text-fill-color: transparent;
      margin-bottom: 10px;
    }

    .file-info {
      display: inline-flex;
      align-items: center;
      gap: 10px;
      color: var(--text-secondary);
      font-size: 0.95em;
      background: rgba(255,255,255,0.03);
      padding: 8px 16px;
      border: 1px solid rgba(255,255,255,0.08);
      border-radius: 10px;
    }

    .results {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(260px, 1fr));
      gap: 20px;
      margin-top: 30px;
    }

    .card {
      background: var(--card-bg);
      border: 1px solid var(--border);
      border-radius: var(--radius);
      padding: 24px 22px;
      box-shadow: var(--shadow);
      transition: all 0.3s ease;
    }

    .card:hover {
      transform: translateY(-4px);
      border-color: var(--neon-cyan);
      box-shadow: 0 10px 30px rgba(0,234,255,0.15);
    }

    .card.primary {
      grid-column: span 2;
      border: 1.5px solid var(--neon-cyan);
      background: linear-gradient(145deg, rgba(0,234,255,0.08), rgba(183,127,255,0.05));
    }

    .label {
      font-size: 0.8em;
      text-transform: uppercase;
      color: var(--text-secondary);
      letter-spacing: 1.2px;
      margin-bottom: 8px;
      font-weight: 600;
    }

    .value {
      font-size: 1.4em;
      font-weight: 700;
      line-height: 1.3;
    }

    .card.primary .value {
      font-size: 1.8em;
      background: linear-gradient(135deg, var(--neon-cyan), var(--neon-purple));
      -webkit-background-clip: text;
      -webkit-text-fill-color: transparent;
    }

    .actions {
      margin-top: 50px;
      text-align: center;
    }

    .btn {
      display: inline-block;
      background: linear-gradient(135deg, var(--neon-cyan), var(--neon-purple));
      color: var(--bg);
      padding: 14px 34px;
      font-weight: 700;
      border-radius: 10px;
      border: none;
      cursor: pointer;
      text-decoration: none;
      text-transform: uppercase;
      letter-spacing: 1px;
      transition: all 0.3s ease;
    }

    .btn:hover {
      transform: translateY(-3px);
      box-shadow: 0 6px 25px rgba(0,234,255,0.35);
    }

    @media (max-width: 768px) {
      header h1 { font-size: 1.8em; }
      .card.primary { grid-column: span 1; }
    }
  </style>
</head>

<body>
  <div class="container">
    <header>
      <h1>Statement Parsed Successfully</h1>
      <div class="file-info">📄 ${fileName}</div>
    </header>

    <div class="results">
      <div class="card primary">
        <div class="label">Card Provider</div>
        <div class="value">${statementData.cardProvider}</div>
      </div>

      <div class="card">
        <div class="label">Card Last 4 Digits</div>
        <div class="value">${statementData.cardLastFourDigits}</div>
      </div>

      <div class="card">
        <div class="label">Card Variant</div>
        <div class="value">${statementData.cardVariant}</div>
      </div>

      <div class="card">
        <div class="label">Billing Cycle</div>
        <div class="value">${statementData.billingCycle}</div>
      </div>

      <div class="card">
        <div class="label">Payment Due Date</div>
        <div class="value">${statementData.paymentDueDate}</div>
      </div>

      <div class="card">
        <div class="label">Total Balance</div>
        <div class="value">${statementData.totalBalance}</div>
      </div>

      <div class="card">
        <div class="label">Total Transactions</div>
        <div class="value">${statementData.totalTransactions}</div>
      </div>

      <div class="card">
        <div class="label">Statement Period</div>
        <div class="value">${statementData.statementPeriod}</div>
      </div>
    </div>

    <div class="actions">
      <a href="/" class="btn">Parse Another Statement</a>
    </div>
  </div>
</body>
</html>
