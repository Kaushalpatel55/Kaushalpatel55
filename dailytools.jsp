<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>DailyKit — Life Tools</title>
<link rel="preconnect" href="https://fonts.googleapis.com">
<link href="https://fonts.googleapis.com/css2?family=Syne:wght@400;600;700;800&family=DM+Mono:wght@300;400;500&display=swap" rel="stylesheet">
<style>

/* 🌞 LIGHT MODE FULL FIX */
body.light-mode {
  --bg: #ffffff;
  --surface: #f4f4f8;
  --card: #ffffff;
  --text: #111;
  --muted: #555;
  --border: rgba(0,0,0,0.1);
}

/* Fix background */
body.light-mode {
  background: var(--bg);
}

/* Toggle UI */
.light-mode .toggle-track{
  background:linear-gradient(135deg,#f4f4f8,#ffffff);
}

.light-mode .toggle-thumb{
  left:40px;
  background:#f5a623;
}

.toggle-thumb{
  position:absolute;
  width:26px;
  height:26px;
  border-radius:50%;
  background:var(--accent);
  left:3px;
  transition:all 0.4s ease;
  box-shadow:0 0 10px rgba(124,110,245,0.6);
}

.icon{
  font-size:12px;
  z-index:1;
  opacity:0.7;
}

/* 🌞 LIGHT MODE STYLE */
.light-mode .toggle-track{
  background:linear-gradient(135deg,#f4f4f8,#ffffff);
}

.light-mode .toggle-thumb{
  left:40px;
  background:#f5a623;
  box-shadow:0 0 10px rgba(245,166,35,0.6);
}

  :root {
    --bg: #0a0a0f;
    --surface: #12121a;
    --card: #1a1a26;
    --border: rgba(255,255,255,0.07);
    --accent: #7c6ef5;
    --accent2: #f5a623;
    --accent3: #4ecdc4;
    --accent4: #ff6b6b;
    --accent5: #a8e063;
    --text: #f0f0f8;
    --muted: #6b6b8a;
    --radius: 16px;
  }
  * { box-sizing: border-box; margin: 0; padding: 0; }
  body {
    background: var(--bg);
    color: var(--text);
    font-family: 'DM Mono', monospace;
    min-height: 100vh;
    background-image:
      radial-gradient(ellipse 600px 400px at 80% 10%, rgba(124,110,245,0.08) 0%, transparent 70%),
      radial-gradient(ellipse 400px 300px at 10% 80%, rgba(78,205,196,0.06) 0%, transparent 70%);
  }

  /* ── HEADER ── */
  header {
    padding: 32px 48px 24px;
    display: flex;
    align-items: center;
    justify-content: space-between;
    border-bottom: 1px solid var(--border);
    position: sticky; top: 0;
    background: rgba(10,10,15,0.85);
    backdrop-filter: blur(12px);
    z-index: 100;
  }
  .logo {
    font-family: 'Syne', sans-serif;
    font-weight: 800;
    font-size: 22px;
    letter-spacing: -0.5px;
  }
  .logo span { color: var(--accent); }
  .live-time {
    font-size: 13px;
    color: var(--muted);
    letter-spacing: 0.05em;
  }
  .live-time strong {
  font-size: 22px;
  color: var(--accent3);
  text-shadow: 0 0 8px rgba(78,205,196,0.6);
}

  /* ── NAV PILLS ── */
  nav {
    display: flex;
    gap: 8px;
    padding: 20px 48px;
    overflow-x: auto;
    scrollbar-width: none;
    border-bottom: 1px solid var(--border);
  }
  nav::-webkit-scrollbar { display: none; }
  .pill {
    white-space: nowrap;
    padding: 7px 16px;
    border-radius: 100px;
    font-size: 12px;
    font-family: 'Syne', sans-serif;
    font-weight: 600;
    letter-spacing: 0.05em;
    cursor: pointer;
    border: 1px solid var(--border);
    background: transparent;
    color: var(--muted);
    transition: all 0.2s;
  }
  .pill:hover { border-color: rgba(255,255,255,0.2); color: var(--text); }
  .pill.active { background: var(--accent); border-color: var(--accent); color: #fff; }

  /* ── MAIN GRID ── */
  main {
    padding: 32px 48px;
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(340px, 1fr));
    gap: 20px;
    max-width: 1400px;
    margin: 0 auto;
  }

  /* ── TOOL CARD ── */
  .tool-card {
    background: var(--card);
    border: 1px solid var(--border);
    border-radius: var(--radius);
    padding: 28px;
    transition: border-color 0.2s, transform 0.15s;
    display: none;
  }
  .tool-card.visible { display: block; }
  .tool-card:hover { border-color: rgba(255,255,255,0.14); transform: translateY(-1px); }
  .tool-card.span2 { grid-column: span 2; }

  .card-head {
    display: flex;
    align-items: center;
    gap: 12px;
    margin-bottom: 24px;
  }
  .card-icon {
    width: 40px; height: 40px;
    border-radius: 10px;
    display: flex; align-items: center; justify-content: center;
    font-size: 18px;
    flex-shrink: 0;
  }
  .card-title {
    font-family: 'Syne', sans-serif;
    font-size: 16px;
    font-weight: 700;
    line-height: 1.2;
  }
  .card-sub { font-size: 11px; color: var(--muted); margin-top: 2px; }

  /* ── INPUTS ── */
  input[type=text], input[type=number], input[type=date], select {
    width: 100%;
    background: var(--surface);
    border: 1px solid var(--border);
    border-radius: 10px;
    color: var(--text);
    font-family: 'DM Mono', monospace;
    font-size: 14px;
    padding: 11px 14px;
    outline: none;
    transition: border-color 0.2s;
    margin-bottom: 12px;
    appearance: none;
  }
  input:focus, select:focus { border-color: var(--accent); }
  select { cursor: pointer; }
  label {
    display: block;
    font-size: 11px;
    color: var(--muted);
    margin-bottom: 6px;
    letter-spacing: 0.06em;
    text-transform: uppercase;
  }

  /* ── BUTTONS ── */
  .btn {
    width: 100%;
    padding: 12px;
    border-radius: 10px;
    border: none;
    font-family: 'Syne', sans-serif;
    font-weight: 700;
    font-size: 13px;
    letter-spacing: 0.05em;
    cursor: pointer;
    transition: opacity 0.2s, transform 0.1s;
    margin-top: 4px;
  }
  .btn:hover { opacity: 0.88; }
  .btn:active { transform: scale(0.98); }
  .btn-purple { background: var(--accent); color: #fff; }
  .btn-teal   { background: var(--accent3); color: #0a0a0f; }
  .btn-amber  { background: var(--accent2); color: #0a0a0f; }
  .btn-red    { background: var(--accent4); color: #fff; }
  .btn-green  { background: var(--accent5); color: #0a0a0f; }

  /* ── RESULT BOX ── */
  .result {
    background: var(--surface);
    border: 1px solid var(--border);
    border-radius: 10px;
    padding: 14px 16px;
    margin-top: 14px;
    font-size: 14px;
    line-height: 1.7;
    min-height: 52px;
    display: none;
  }
  .result.show { display: block; }
  .result-big {
    font-family: 'Syne', sans-serif;
    font-size: 28px;
    font-weight: 700;
    line-height: 1.2;
    margin-bottom: 4px;
  }
  .result-label { font-size: 11px; color: var(--muted); }
  .result-grid {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 10px;
    margin-top: 12px;
  }
  .stat {
    background: rgba(255,255,255,0.04);
    border-radius: 8px;
    padding: 10px 12px;
  }
  .stat-val { font-weight: 500; font-size: 15px; }
  .stat-lbl { font-size: 10px; color: var(--muted); margin-top: 2px; }

  /* ── CALCULATOR ── */
  .calc-display {
    background: var(--surface);
    border: 1px solid var(--border);
    border-radius: 12px;
    padding: 16px 18px;
    text-align: right;
    margin-bottom: 14px;
    min-height: 80px;
    display: flex;
    flex-direction: column;
    justify-content: flex-end;
  }
  .calc-expr { font-size: 12px; color: var(--muted); min-height: 18px; word-break: break-all; }
  .calc-val  { font-family: 'Syne', sans-serif; font-size: 32px; font-weight: 700; word-break: break-all; }

  .calc-grid {
    display: grid;
    grid-template-columns: repeat(5, 1fr);
    gap: 8px;
  }
  .ckey {
    padding: 12px 4px;
    border-radius: 10px;
    border: 1px solid var(--border);
    background: var(--surface);
    color: var(--text);
    font-family: 'Syne', sans-serif;
    font-size: 13px;
    font-weight: 600;
    cursor: pointer;
    transition: background 0.15s, transform 0.1s;
    text-align: center;
  }
  .ckey:hover { background: rgba(255,255,255,0.08); }
  .ckey:active { transform: scale(0.96); }
  .ckey.op   { color: var(--accent2); }
  .ckey.fn   { color: var(--accent3); font-size: 11px; }
  .ckey.eq   { background: var(--accent); border-color: var(--accent); color: #fff; }
  .ckey.clr  { color: var(--accent4); }
  .ckey.span2 { grid-column: span 2; }

  /* ── BMI BAR ── */
  .bmi-bar {
    height: 10px;
    border-radius: 100px;
    background: linear-gradient(to right, #4ecdc4 0%, #a8e063 25%, #f5a623 50%, #ff6b6b 75%, #c0392b 100%);
    position: relative;
    margin: 14px 0 20px;
  }
  .bmi-needle {
    position: absolute;
    top: -4px;
    width: 18px; height: 18px;
    border-radius: 50%;
    background: #fff;
    transform: translateX(-50%);
    border: 2px solid var(--bg);
    transition: left 0.4s ease;
  }

  /* ── UNIT CONVERTER ── */
  .conv-row { display: flex; gap: 10px; align-items: flex-end; }
  .conv-row .field { flex: 1; }
  .conv-swap {
    background: var(--surface);
    border: 1px solid var(--border);
    border-radius: 10px;
    width: 38px; height: 40px;
    display: flex; align-items: center; justify-content: center;
    cursor: pointer;
    font-size: 16px;
    margin-bottom: 12px;
    transition: background 0.15s;
    flex-shrink: 0;
  }
  .conv-swap:hover { background: rgba(255,255,255,0.08); }

  /* ── CURRENCY FLAGS ── */
  .currency-row { display: flex; gap: 10px; }
  .currency-row .field { flex: 1; }

  /* ── RESPONSIVE ── */
  @media (max-width: 700px) {
    header { padding: 20px 20px 16px; }
    nav    { padding: 14px 20px; }
    main   { padding: 20px; gap: 16px; }
    .tool-card.span2 { grid-column: span 1; }
    .calc-grid { grid-template-columns: repeat(4,1fr); }
    .ckey.fn { display: none; }
  }
</style>
</head>
<body>

<header>

<div class="theme-toggle" onclick="toggleTheme()">
  <div class="toggle-track">
    <div class="toggle-thumb"></div>
    <span class="icon sun">☀</span>
    <span class="icon moon">🌙</span>
  </div>
</div>

<button class="btn btn-red" style="width:auto;padding:8px 16px;" onclick="resetAll()">
  🔄 Reset All
</button>

  <div class="logo">Daily<span>Kit</span></div>
  <div class="live-time">📅 <strong id="live-clock">--:--:--</strong></div>
</header>

<nav>
  <button class="pill active" onclick="filter('all')">All Tools</button>
  <button class="pill" onclick="filter('calc')">Calculator</button>
  <button class="pill" onclick="filter('currency')">Currency</button>
  <button class="pill" onclick="filter('age')">Age / DOB</button>
  <button class="pill" onclick="filter('health')">Health</button>
  <button class="pill" onclick="filter('convert')">Converters</button>
</nav>

<main id="grid">

  <!-- ════════════════ HYPER CALCULATOR ════════════════ -->
  <div class="tool-card visible span2" data-cat="calc">
    <div class="card-head">
      <div class="card-icon" style="background:rgba(124,110,245,0.15)">🧮</div>
      <div>
        <div class="card-title">Hyper Calculator</div>
        <div class="card-sub">Scientific · Trigonometry · Powers</div>
      </div>
    </div>
    <div class="calc-display">
      <div class="calc-expr" id="calc-expr"></div>
      <div class="calc-val"  id="calc-val">0</div>
    </div>
    <div class="calc-grid">
      <!-- Row 1 -->
      <button class="ckey fn" onclick="calcFn('sin')">sin</button>
      <button class="ckey fn" onclick="calcFn('cos')">cos</button>
      <button class="ckey fn" onclick="calcFn('tan')">tan</button>
      <button class="ckey fn" onclick="calcFn('log')">log</button>
      <button class="ckey fn" onclick="calcFn('ln')">ln</button>
      <!-- Row 2 -->
      <button class="ckey fn" onclick="calcFn('sqrt')">√</button>
      <button class="ckey fn" onclick="calcFn('sq')">x²</button>
      <button class="ckey fn" onclick="calcFn('inv')">1/x</button>
      <button class="ckey fn" onclick="calcFn('pi')">π</button>
      <button class="ckey fn" onclick="calcFn('e')">e</button>
      <!-- Row 3 -->
      <button class="ckey clr" onclick="calcClear()">AC</button>
      <button class="ckey clr" onclick="calcBackspace()">⌫</button>
      <button class="ckey fn"  onclick="calcFn('pct')">%</button>
      <button class="ckey op"  onclick="calcInput('**')">xʸ</button>
      <button class="ckey op"  onclick="calcInput('/')">÷</button>
      <!-- Row 4 -->
      <button class="ckey" onclick="calcInput('7')">7</button>
      <button class="ckey" onclick="calcInput('8')">8</button>
      <button class="ckey" onclick="calcInput('9')">9</button>
      <button class="ckey op span2" onclick="calcInput('*')">×</button>
      <!-- Row 5 -->
      <button class="ckey" onclick="calcInput('4')">4</button>
      <button class="ckey" onclick="calcInput('5')">5</button>
      <button class="ckey" onclick="calcInput('6')">6</button>
      <button class="ckey op span2" onclick="calcInput('-')">−</button>
      <!-- Row 6 -->
      <button class="ckey" onclick="calcInput('1')">1</button>
      <button class="ckey" onclick="calcInput('2')">2</button>
      <button class="ckey" onclick="calcInput('3')">3</button>
      <button class="ckey op span2" onclick="calcInput('+')">+</button>
      <!-- Row 7 -->
      <button class="ckey" onclick="calcInput('(')"> ( </button>
      <button class="ckey" onclick="calcInput('0')">0</button>
      <button class="ckey" onclick="calcInput('.')">.</button>
      <button class="ckey" onclick="calcInput(')')"> ) </button>
      <button class="ckey eq" onclick="calcEval()">=</button>
    </div>
  </div>

  <!-- ════════════════ CURRENCY CONVERTER ════════════════ -->
  <div class="tool-card visible" data-cat="currency">
    <div class="card-head">
      <div class="card-icon" style="background:rgba(245,166,35,0.15)">💱</div>
      <div>
        <div class="card-title">Currency Converter</div>
        <div class="card-sub">Live approximate rates</div>
      </div>
    </div>
    <div class="currency-row">
      <div class="field">
        <label>Amount</label>
        <input type="number" id="cur-amount" value="100" placeholder="Enter amount">
      </div>
    </div>
    <div class="currency-row">
      <div class="field">
        <label>From</label>
        <select id="cur-from"></select>
      </div>
      <div class="field">
        <label>To</label>
        <select id="cur-to"></select>
      </div>
    </div>
    <button class="btn btn-amber" onclick="convertCurrency()">CONVERT</button>
    <div class="result" id="cur-result">
      <div class="result-big" id="cur-out">—</div>
      <div class="result-label" id="cur-rate-label">—</div>
    </div>
    <div style="margin-top:10px;font-size:10px;color:var(--muted)">⚠ Rates are approximate reference values. Use a bank for exact conversions.</div>
  </div>

  <!-- ════════════════ AGE / DOB CALCULATOR ════════════════ -->
  <div class="tool-card visible" data-cat="age">
    <div class="card-head">
      <div class="card-icon" style="background:rgba(78,205,196,0.15)">🎂</div>
      <div>
        <div class="card-title">Life Calculator</div>
        <div class="card-sub">How long you've been alive</div>
      </div>
    </div>
    <label>Date of Birth</label>
    <input type="date" id="dob-input" max="">
    <button class="btn btn-teal" onclick="calcAge()">CALCULATE MY LIFE</button>
    <div class="result" id="age-result">
      <div class="result-big" id="age-years">—</div>
      <div class="result-label">years old</div>
      <div class="result-grid">
        <div class="stat"><div class="stat-val" id="age-months">—</div><div class="stat-lbl">Total Months</div></div>
        <div class="stat"><div class="stat-val" id="age-weeks">—</div><div class="stat-lbl">Total Weeks</div></div>
        <div class="stat"><div class="stat-val" id="age-days">—</div><div class="stat-lbl">Total Days</div></div>
        <div class="stat"><div class="stat-val" id="age-hours">—</div><div class="stat-lbl">Total Hours</div></div>
        <div class="stat"><div class="stat-val" id="age-minutes">—</div><div class="stat-lbl">Total Minutes</div></div>
        <div class="stat"><div class="stat-val" id="age-seconds">—</div><div class="stat-lbl">Total Seconds</div></div>
        <div class="stat" style="grid-column:span 2"><div class="stat-val" id="age-next">—</div><div class="stat-lbl">Days until next birthday 🎉</div></div>
      </div>
    </div>
  </div>

  <!-- ════════════════ BMI CALCULATOR ════════════════ -->
  <div class="tool-card visible" data-cat="health">
    <div class="card-head">
      <div class="card-icon" style="background:rgba(255,107,107,0.15)">⚖️</div>
      <div>
        <div class="card-title">BMI Calculator</div>
        <div class="card-sub">Body Mass Index</div>
      </div>
    </div>
    <div style="display:flex;gap:10px">
      <div style="flex:1">
        <label>Weight (kg)</label>
        <input type="number" id="bmi-weight" placeholder="70" min="1">
      </div>
      <div style="flex:1">
        <label>Height (cm)</label>
        <input type="number" id="bmi-height" placeholder="170" min="1">
      </div>
    </div>
    <button class="btn btn-red" onclick="calcBMI()">CALCULATE BMI</button>
    <div class="result" id="bmi-result">
      <div class="result-big" id="bmi-val">—</div>
      <div class="result-label" id="bmi-label">—</div>
      <div class="bmi-bar"><div class="bmi-needle" id="bmi-needle" style="left:0%"></div></div>
      <div style="display:flex;justify-content:space-between;font-size:10px;color:var(--muted)">
        <span>Underweight</span><span>Normal</span><span>Overweight</span><span>Obese</span>
      </div>
    </div>
  </div>

  <!-- ════════════════ UNIT CONVERTER ════════════════ -->
  <div class="tool-card visible" data-cat="convert">
    <div class="card-head">
      <div class="card-icon" style="background:rgba(168,224,99,0.15)">🔄</div>
      <div>
        <div class="card-title">Unit Converter</div>
        <div class="card-sub">Length · Weight · Temp · Area · Speed</div>
      </div>
    </div>
    <label>Category</label>
    <select id="unit-cat" onchange="updateUnitOptions()">
      <option value="length">Length</option>
      <option value="weight">Weight</option>
      <option value="temp">Temperature</option>
      <option value="area">Area</option>
      <option value="speed">Speed</option>
      <option value="data">Data Size</option>
    </select>
    <div class="conv-row">
      <div class="field">
        <label>Value</label>
        <input type="number" id="unit-val" placeholder="Enter value" oninput="convertUnit()">
      </div>
      <div class="conv-swap" onclick="swapUnits()" title="Swap">⇄</div>
    </div>
    <div style="display:flex;gap:10px">
      <div style="flex:1">
        <label>From</label>
        <select id="unit-from" onchange="convertUnit()"></select>
      </div>
      <div style="flex:1">
        <label>To</label>
        <select id="unit-to" onchange="convertUnit()"></select>
      </div>
    </div>
    <div class="result show" id="unit-result">
      <div class="result-big" id="unit-out">—</div>
      <div class="result-label" id="unit-label">Enter a value above</div>
    </div>
  </div>

  <!-- ════════════════ LOAN / EMI CALCULATOR ════════════════ -->
  <div class="tool-card visible" data-cat="calc">
    <div class="card-head">
      <div class="card-icon" style="background:rgba(124,110,245,0.15)">🏦</div>
      <div>
        <div class="card-title">EMI / Loan Calculator</div>
        <div class="card-sub">Monthly installment planner</div>
      </div>
    </div>
    <label>Principal Amount (₹)</label>
    <input type="number" id="emi-principal" placeholder="500000" value="500000">
    <label>Annual Interest Rate (%)</label>
    <input type="number" id="emi-rate" placeholder="8.5" value="8.5" step="0.1">
    <label>Loan Tenure (months)</label>
    <input type="number" id="emi-tenure" placeholder="60" value="60">
    <button class="btn btn-purple" onclick="calcEMI()">CALCULATE EMI</button>
    <div class="result" id="emi-result">
      <div class="result-big" id="emi-monthly">—</div>
      <div class="result-label">per month</div>
      <div class="result-grid">
        <div class="stat"><div class="stat-val" id="emi-total">—</div><div class="stat-lbl">Total Payment</div></div>
        <div class="stat"><div class="stat-val" id="emi-interest">—</div><div class="stat-lbl">Total Interest</div></div>
      </div>
    </div>
  </div>

  <!-- ════════════════ SPEED / DISTANCE / TIME ════════════════ -->
  <div class="tool-card visible" data-cat="convert">
    <div class="card-head">
      <div class="card-icon" style="background:rgba(245,166,35,0.15)">🚀</div>
      <div>
        <div class="card-title">Speed · Distance · Time</div>
        <div class="card-sub">Fill any 2, solve the 3rd</div>
      </div>
    </div>
    <label>Speed (km/h)</label>
    <input type="number" id="sdt-speed" placeholder="leave blank to solve">
    <label>Distance (km)</label>
    <input type="number" id="sdt-distance" placeholder="leave blank to solve">
    <label>Time (hours)</label>
    <input type="number" id="sdt-time" placeholder="leave blank to solve">
    <button class="btn btn-amber" onclick="calcSDT()">SOLVE</button>
    <div class="result" id="sdt-result">
      <div class="result-big" id="sdt-out">—</div>
      <div class="result-label" id="sdt-label">—</div>
    </div>
  </div>

  <!-- ════════════════ PERCENTAGE CALCULATOR ════════════════ -->
  <div class="tool-card visible" data-cat="calc">
    <div class="card-head">
      <div class="card-icon" style="background:rgba(168,224,99,0.15)">📊</div>
      <div>
        <div class="card-title">Percentage Calculator</div>
        <div class="card-sub">3-in-1 percentage solver</div>
      </div>
    </div>
    <div style="background:var(--surface);border-radius:10px;padding:16px;margin-bottom:12px">
      <div style="font-size:11px;color:var(--muted);margin-bottom:8px">WHAT IS X% OF Y?</div>
      <div style="display:flex;gap:8px;align-items:center">
        <input type="number" id="pct1-x" placeholder="X" style="margin:0;width:80px">
        <span style="color:var(--muted);font-size:13px">% of</span>
        <input type="number" id="pct1-y" placeholder="Y" style="margin:0;flex:1">
        <button class="btn btn-green" style="width:auto;padding:11px 14px;margin:0" onclick="calcPct1()">=</button>
        <span id="pct1-out" style="font-weight:600;font-size:16px;min-width:50px;text-align:right">—</span>
      </div>
    </div>
    <div style="background:var(--surface);border-radius:10px;padding:16px;margin-bottom:12px">
      <div style="font-size:11px;color:var(--muted);margin-bottom:8px">X IS WHAT % OF Y?</div>
      <div style="display:flex;gap:8px;align-items:center">
        <input type="number" id="pct2-x" placeholder="X" style="margin:0;width:80px">
        <span style="color:var(--muted);font-size:13px">of</span>
        <input type="number" id="pct2-y" placeholder="Y" style="margin:0;flex:1">
        <button class="btn btn-green" style="width:auto;padding:11px 14px;margin:0" onclick="calcPct2()">=</button>
        <span id="pct2-out" style="font-weight:600;font-size:16px;min-width:60px;text-align:right">—</span>
      </div>
    </div>
    <div style="background:var(--surface);border-radius:10px;padding:16px">
      <div style="font-size:11px;color:var(--muted);margin-bottom:8px">% CHANGE FROM X TO Y</div>
      <div style="display:flex;gap:8px;align-items:center">
        <input type="number" id="pct3-x" placeholder="From" style="margin:0;flex:1">
        <span style="color:var(--muted)">→</span>
        <input type="number" id="pct3-y" placeholder="To" style="margin:0;flex:1">
        <button class="btn btn-green" style="width:auto;padding:11px 14px;margin:0" onclick="calcPct3()">=</button>
        <span id="pct3-out" style="font-weight:600;font-size:16px;min-width:60px;text-align:right">—</span>
      </div>
    </div>
  </div>

  <!-- ════════════════ DATE DIFFERENCE ════════════════ -->
  <div class="tool-card visible" data-cat="age">
    <div class="card-head">
      <div class="card-icon" style="background:rgba(78,205,196,0.15)">📅</div>
      <div>
        <div class="card-title">Date Difference</div>
        <div class="card-sub">Days between two dates</div>
      </div>
    </div>
    <label>Start Date</label>
    <input type="date" id="dd-from">
    <label>End Date</label>
    <input type="date" id="dd-to">
    <button class="btn btn-teal" onclick="calcDateDiff()">CALCULATE DIFFERENCE</button>
    <div class="result" id="dd-result">
      <div class="result-grid">
        <div class="stat"><div class="stat-val" id="dd-days">—</div><div class="stat-lbl">Days</div></div>
        <div class="stat"><div class="stat-val" id="dd-weeks">—</div><div class="stat-lbl">Weeks</div></div>
        <div class="stat"><div class="stat-val" id="dd-months">—</div><div class="stat-lbl">Months</div></div>
        <div class="stat"><div class="stat-val" id="dd-years">—</div><div class="stat-lbl">Years</div></div>
      </div>
    </div>
  </div>

</main>

<footer style="text-align:center;padding:24px;font-size:11px;color:var(--muted);border-top:1px solid var(--border)">
  DailyKit — Built with JSP &amp; Vanilla JS · All calculations run client-side
</footer>

<script>
// ═══════════════ CLOCK ═══════════════
function updateClock() {
  const now = new Date();
  document.getElementById('live-clock').textContent =
    now.toLocaleTimeString('en-IN', { hour12: true });
}
setInterval(updateClock, 1000);
updateClock();

// ═══════════════ FILTER ═══════════════
function filter(cat) {
  document.querySelectorAll('.pill').forEach(p => p.classList.remove('active'));
  event.target.classList.add('active');
  document.querySelectorAll('.tool-card').forEach(c => {
    if (cat === 'all' || c.dataset.cat === cat) c.classList.add('visible');
    else c.classList.remove('visible');
  });
}

// ═══════════════ CALCULATOR ═══════════════
let calcExpr = '', calcDisplay = '0', justEvaled = false;

function calcInput(k) {
  if (justEvaled && !isNaN(k) && k !== '.') { calcExpr = ''; }
  justEvaled = false;
  calcExpr += k;
  document.getElementById('calc-expr').textContent = calcExpr;
  try {
    let preview = Function('"use strict"; return (' + calcExpr + ')')();
    if (isFinite(preview)) document.getElementById('calc-val').textContent = +preview.toFixed(10);
  } catch(e) {}
}

function calcFn(fn) {
  justEvaled = false;
  const v = parseFloat(document.getElementById('calc-val').textContent) || 0;
  let r;
  switch(fn) {
    case 'sin':  r = Math.sin(v * Math.PI/180); break;
    case 'cos':  r = Math.cos(v * Math.PI/180); break;
    case 'tan':  r = Math.tan(v * Math.PI/180); break;
    case 'log':  r = Math.log10(v); break;
    case 'ln':   r = Math.log(v); break;
    case 'sqrt': r = Math.sqrt(v); break;
    case 'sq':   r = v * v; break;
    case 'inv':  r = 1 / v; break;
    case 'pi':   calcExpr += 'Math.PI'; document.getElementById('calc-expr').textContent = calcExpr; return;
    case 'e':    calcExpr += 'Math.E';  document.getElementById('calc-expr').textContent = calcExpr; return;
    case 'pct':  r = v / 100; break;
  }
  r = +r.toFixed(10);
  calcExpr = String(r);
  document.getElementById('calc-expr').textContent = fn + '(' + v + ')';
  document.getElementById('calc-val').textContent = r;
  justEvaled = true;
}

function calcEval() {
  try {
    let r = Function('"use strict"; return (' + calcExpr.replace(/\*\*/g,'**') + ')')();
    r = +parseFloat(r).toFixed(10);
    document.getElementById('calc-expr').textContent = calcExpr + ' =';
    document.getElementById('calc-val').textContent = r;
    calcExpr = String(r);
    justEvaled = true;
  } catch(e) {
    document.getElementById('calc-val').textContent = 'Error';
    calcExpr = '';
  }
}

function calcClear() {
  calcExpr = '';
  document.getElementById('calc-expr').textContent = '';
  document.getElementById('calc-val').textContent = '0';
  justEvaled = false;
}

function calcBackspace() {
  calcExpr = calcExpr.slice(0, -1);
  document.getElementById('calc-expr').textContent = calcExpr;
  if (!calcExpr) document.getElementById('calc-val').textContent = '0';
}

document.addEventListener('keydown', function(e) {
  const k = e.key;
  if ('0123456789.+-*/()'.includes(k)) calcInput(k);
  else if (k === 'Enter') calcEval();
  else if (k === 'Backspace') calcBackspace();
  else if (k === 'Escape') calcClear();
  else if (k === '%') calcFn('pct');
  else if (k === '^') calcInput('**');
});

// ═══════════════ CURRENCY ═══════════════
const CURRENCIES = {
  USD: { symbol: '$', rate: 1 },
  EUR: { symbol: '€', rate: 0.92 },
  GBP: { symbol: '£', rate: 0.79 },
  INR: { symbol: '₹', rate: 83.5 },
  JPY: { symbol: '¥', rate: 149.5 },
  CNY: { symbol: '¥', rate: 7.24 },
  AUD: { symbol: 'A$', rate: 1.53 },
  CAD: { symbol: 'C$', rate: 1.36 },
  CHF: { symbol: 'Fr', rate: 0.89 },
  SGD: { symbol: 'S$', rate: 1.34 },
  AED: { symbol: 'د.إ', rate: 3.67 },
  SAR: { symbol: '﷼', rate: 3.75 },
  BRL: { symbol: 'R$', rate: 4.97 },
  MXN: { symbol: 'MX$', rate: 17.1 },
  ZAR: { symbol: 'R', rate: 18.6 },
  KRW: { symbol: '₩', rate: 1325 },
  HKD: { symbol: 'HK$', rate: 7.82 },
  SEK: { symbol: 'kr', rate: 10.4 },
  NOK: { symbol: 'kr', rate: 10.6 },
  THB: { symbol: '฿', rate: 35.1 },
  MYR: { symbol: 'RM', rate: 4.72 },
  IDR: { symbol: 'Rp', rate: 15600 },
  PKR: { symbol: '₨', rate: 278 },
  BDT: { symbol: '৳', rate: 110 },
  NPR: { symbol: '₨', rate: 133 }
};

function populateCurrencyDrops() {
  ['cur-from','cur-to'].forEach((id, i) => {
    const sel = document.getElementById(id);
    Object.keys(CURRENCIES).forEach(c => {
      const opt = document.createElement('option');
      opt.value = c; opt.textContent = c + ' — ' + CURRENCIES[c].symbol;
      if ((i === 0 && c === 'USD') || (i === 1 && c === 'INR')) opt.selected = true;
      sel.appendChild(opt);
    });
  });
}
populateCurrencyDrops();

function convertCurrency() {
  const amount = parseFloat(document.getElementById('cur-amount').value);
  const from = document.getElementById('cur-from').value;
  const to = document.getElementById('cur-to').value;
  if (isNaN(amount)) return;
  const inUSD = amount / CURRENCIES[from].rate;
  const result = inUSD * CURRENCIES[to].rate;
  const rate = CURRENCIES[to].rate / CURRENCIES[from].rate;
  document.getElementById('cur-out').textContent =
    CURRENCIES[to].symbol + ' ' + result.toLocaleString('en', {maximumFractionDigits: 4});
  document.getElementById('cur-rate-label').textContent =
    '1 ' + from + ' = ' + rate.toFixed(6) + ' ' + to + '  (approx. reference rate)';
  const r = document.getElementById('cur-result');
  r.classList.add('show');
}

// ═══════════════ AGE / LIFE ═══════════════
function calcAge() {
  const dob = new Date(document.getElementById('dob-input').value);
  if (isNaN(dob)) return;
  const now = new Date();
  const diffMs = now - dob;
  if (diffMs < 0) { alert('Date of birth cannot be in the future!'); return; }

  const totalSeconds = Math.floor(diffMs / 1000);
  const totalMinutes = Math.floor(totalSeconds / 60);
  const totalHours   = Math.floor(totalMinutes / 60);
  const totalDays    = Math.floor(totalHours / 24);
  const totalWeeks   = Math.floor(totalDays / 7);
  const totalMonths  = (now.getFullYear() - dob.getFullYear()) * 12 + (now.getMonth() - dob.getMonth());
  const totalYears   = now.getFullYear() - dob.getFullYear() -
    ((now.getMonth() < dob.getMonth() || (now.getMonth() === dob.getMonth() && now.getDate() < dob.getDate())) ? 1 : 0);

  const nextBday = new Date(now.getFullYear(), dob.getMonth(), dob.getDate());
  if (nextBday < now) nextBday.setFullYear(now.getFullYear() + 1);
  const daysToNext = Math.ceil((nextBday - now) / 86400000);

  document.getElementById('age-years').textContent   = totalYears;
  document.getElementById('age-months').textContent  = totalMonths.toLocaleString();
  document.getElementById('age-weeks').textContent   = totalWeeks.toLocaleString();
  document.getElementById('age-days').textContent    = totalDays.toLocaleString();
  document.getElementById('age-hours').textContent   = totalHours.toLocaleString();
  document.getElementById('age-minutes').textContent = totalMinutes.toLocaleString();
  document.getElementById('age-seconds').textContent = totalSeconds.toLocaleString();
  document.getElementById('age-next').textContent    = daysToNext + ' days';
  document.getElementById('age-result').classList.add('show');
}

// ═══════════════ BMI ═══════════════
function calcBMI() {
  const w = parseFloat(document.getElementById('bmi-weight').value);
  const h = parseFloat(document.getElementById('bmi-height').value) / 100;
  if (!w || !h) return;
  const bmi = w / (h * h);
  let label, color, pct;
  if      (bmi < 18.5) { label = 'Underweight'; color = '#4ecdc4'; pct = Math.max(2, (bmi/18.5)*20); }
  else if (bmi < 25)   { label = 'Normal weight'; color = '#a8e063'; pct = 20 + ((bmi-18.5)/6.5)*25; }
  else if (bmi < 30)   { label = 'Overweight'; color = '#f5a623'; pct = 45 + ((bmi-25)/5)*25; }
  else                 { label = 'Obese'; color = '#ff6b6b'; pct = Math.min(97, 70 + ((bmi-30)/10)*27); }
  document.getElementById('bmi-val').textContent = bmi.toFixed(1);
  document.getElementById('bmi-val').style.color = color;
  document.getElementById('bmi-label').textContent = label;
  document.getElementById('bmi-needle').style.left = pct + '%';
  document.getElementById('bmi-result').classList.add('show');
}

// ═══════════════ UNIT CONVERTER ═══════════════
const UNITS = {
  length: {
    Meter: 1, Kilometer: 1000, Centimeter: 0.01, Millimeter: 0.001,
    Mile: 1609.34, Yard: 0.9144, Foot: 0.3048, Inch: 0.0254, 'Nautical Mile': 1852
  },
  weight: {
    Kilogram: 1, Gram: 0.001, Milligram: 0.000001,
    Pound: 0.453592, Ounce: 0.0283495, Ton: 1000, Quintal: 100
  },
  area: {
    'm²': 1, 'km²': 1e6, 'cm²': 0.0001, 'Hectare': 10000,
    'Acre': 4046.86, 'ft²': 0.092903, 'Bigha(IN)': 2508.38
  },
  speed: {
    'km/h': 1, 'm/s': 3.6, mph: 1.60934, Knot: 1.852, 'Mach': 1235.52
  },
  data: {
    Bit: 1, Byte: 8, Kilobyte: 8192, Megabyte: 8388608,
    Gigabyte: 8589934592, Terabyte: 8796093022208
  }
};

function updateUnitOptions() {
  const cat = document.getElementById('unit-cat').value;
  ['unit-from','unit-to'].forEach((id, i) => {
    const sel = document.getElementById(id);
    sel.innerHTML = '';
    const keys = cat === 'temp' ? ['Celsius','Fahrenheit','Kelvin'] : Object.keys(UNITS[cat]);
    keys.forEach((k, idx) => {
      const opt = document.createElement('option');
      opt.value = k; opt.textContent = k;
      if (idx === (i === 1 ? 1 : 0)) opt.selected = true;
      sel.appendChild(opt);
    });
  });
  convertUnit();
}

function convertTemp(val, from, to) {
  let c;
  if (from === 'Celsius') c = val;
  else if (from === 'Fahrenheit') c = (val - 32) * 5/9;
  else c = val - 273.15;
  if (to === 'Celsius') return c;
  if (to === 'Fahrenheit') return c * 9/5 + 32;
  return c + 273.15;
}

function convertUnit() {
  const cat = document.getElementById('unit-cat').value;
  const val = parseFloat(document.getElementById('unit-val').value);
  const from = document.getElementById('unit-from').value;
  const to = document.getElementById('unit-to').value;
  if (isNaN(val)) { document.getElementById('unit-out').textContent = '—'; return; }
  let result;
  if (cat === 'temp') { result = convertTemp(val, from, to); }
  else { result = val * UNITS[cat][from] / UNITS[cat][to]; }
  const fmt = Math.abs(result) < 0.001 || Math.abs(result) > 1e9
    ? result.toExponential(4) : +result.toFixed(8);
  document.getElementById('unit-out').textContent = fmt + ' ' + to;
  document.getElementById('unit-label').textContent = val + ' ' + from + ' = ' + fmt + ' ' + to;
  document.getElementById('unit-result').classList.add('show');
}

function swapUnits() {
  const f = document.getElementById('unit-from');
  const t = document.getElementById('unit-to');
  const tmp = f.value; f.value = t.value; t.value = tmp;
  convertUnit();
}

updateUnitOptions();

// ═══════════════ EMI ═══════════════
function calcEMI() {
  const P = parseFloat(document.getElementById('emi-principal').value);
  const r = parseFloat(document.getElementById('emi-rate').value) / 1200;
  const n = parseInt(document.getElementById('emi-tenure').value);
  if (!P || !r || !n) return;
  const emi = P * r * Math.pow(1+r, n) / (Math.pow(1+r, n) - 1);
  const total = emi * n;
  const interest = total - P;
  const fmt = v => '₹' + Math.round(v).toLocaleString('en-IN');
  document.getElementById('emi-monthly').textContent = fmt(emi);
  document.getElementById('emi-total').textContent = fmt(total);
  document.getElementById('emi-interest').textContent = fmt(interest);
  document.getElementById('emi-result').classList.add('show');
}

// ═══════════════ SPEED · DISTANCE · TIME ═══════════════
function calcSDT() {
  const s = document.getElementById('sdt-speed').value;
  const d = document.getElementById('sdt-distance').value;
  const t = document.getElementById('sdt-time').value;
  const blanks = [s,d,t].filter(v => v === '').length;
  if (blanks !== 1) { alert('Fill exactly 2 fields and leave 1 blank.'); return; }
  let res, label;
  if (s === '') { res = parseFloat(d)/parseFloat(t); label = 'Speed: ' + res.toFixed(2) + ' km/h'; }
  else if (d === '') { res = parseFloat(s)*parseFloat(t); label = 'Distance: ' + res.toFixed(2) + ' km'; }
  else { res = parseFloat(d)/parseFloat(s); label = 'Time: ' + res.toFixed(4) + ' hrs (' + (res*60).toFixed(1) + ' min)'; }
  document.getElementById('sdt-out').textContent = res.toFixed(4);
  document.getElementById('sdt-label').textContent = label;
  document.getElementById('sdt-result').classList.add('show');
}

// ═══════════════ PERCENTAGE ═══════════════
function calcPct1() {
  const x = parseFloat(document.getElementById('pct1-x').value);
  const y = parseFloat(document.getElementById('pct1-y').value);
  document.getElementById('pct1-out').textContent = isNaN(x)||isNaN(y) ? '—' : +(x*y/100).toFixed(4);
}
function calcPct2() {
  const x = parseFloat(document.getElementById('pct2-x').value);
  const y = parseFloat(document.getElementById('pct2-y').value);
  document.getElementById('pct2-out').textContent = isNaN(x)||isNaN(y) ? '—' : +(x/y*100).toFixed(2) + '%';
}
function calcPct3() {
  const x = parseFloat(document.getElementById('pct3-x').value);
  const y = parseFloat(document.getElementById('pct3-y').value);
  if (isNaN(x)||isNaN(y)||x===0) { document.getElementById('pct3-out').textContent = '—'; return; }
  const chg = ((y-x)/Math.abs(x)*100).toFixed(2);
  const el = document.getElementById('pct3-out');
  el.textContent = (chg > 0 ? '+' : '') + chg + '%';
  el.style.color = chg >= 0 ? '#a8e063' : '#ff6b6b';
}

// ═══════════════ DATE DIFFERENCE ═══════════════
function calcDateDiff() {
  const a = new Date(document.getElementById('dd-from').value);
  const b = new Date(document.getElementById('dd-to').value);
  if (isNaN(a)||isNaN(b)) return;
  const diffMs = Math.abs(b - a);
  const days  = Math.floor(diffMs / 86400000);
  const weeks = Math.floor(days / 7);
  const months = Math.abs((b.getFullYear()-a.getFullYear())*12 + b.getMonth()-a.getMonth());
  const years  = Math.floor(months / 12);
  document.getElementById('dd-days').textContent   = days.toLocaleString();
  document.getElementById('dd-weeks').textContent  = weeks.toLocaleString();
  document.getElementById('dd-months').textContent = months.toLocaleString();
  document.getElementById('dd-years').textContent  = years.toLocaleString();
  document.getElementById('dd-result').classList.add('show');
}

// Set max DOB
document.getElementById('dob-input').max = new Date().toISOString().split('T')[0];

function resetAll(){

	  // 🧮 Calculator
	  if(typeof calcClear === "function"){
	    calcClear();
	  }

	  // 💱 Currency
	  document.getElementById('cur-amount').value = "";
	  document.getElementById('cur-out').textContent = "—";
	  document.getElementById('cur-rate-label').textContent = "—";
	  document.getElementById('cur-result').classList.remove('show');
	  document.getElementById('cur-from').value = "USD";
	  document.getElementById('cur-to').value = "INR";

	  // 🎂 Age
	  document.getElementById('dob-input').value = "";
	  document.getElementById('age-result').classList.remove('show');

	  // ⚖️ BMI
	  document.getElementById('bmi-weight').value = "";
	  document.getElementById('bmi-height').value = "";
	  document.getElementById('bmi-result').classList.remove('show');
	  document.getElementById('bmi-needle').style.left = "0%";

	  // 🔄 Unit Converter
	  document.getElementById('unit-val').value = "";
	  document.getElementById('unit-out').textContent = "—";

	  // 🏦 EMI
	  document.getElementById('emi-principal').value = "";
	  document.getElementById('emi-rate').value = "";
	  document.getElementById('emi-tenure').value = "";
	  document.getElementById('emi-result').classList.remove('show');

	  // 🚀 Speed Distance Time
	  document.getElementById('sdt-speed').value = "";
	  document.getElementById('sdt-distance').value = "";
	  document.getElementById('sdt-time').value = "";
	  document.getElementById('sdt-result').classList.remove('show');

	  // 📊 Percentage
	  ['pct1-x','pct1-y','pct2-x','pct2-y','pct3-x','pct3-y'].forEach(id=>{
	    document.getElementById(id).value="";
	  });
	  ['pct1-out','pct2-out','pct3-out'].forEach(id=>{
	    document.getElementById(id).textContent="—";
	  });

	  // 📅 Date Difference
	  document.getElementById('dd-from').value = "";
	  document.getElementById('dd-to').value = "";
	  document.getElementById('dd-result').classList.remove('show');

	  console.log("All tools reset ✅");
	}
	
function toggleTheme(){
	  document.body.classList.toggle("light-mode");

	  let mode = document.body.classList.contains("light-mode") ? "light" : "dark";
	  localStorage.setItem("theme", mode);
	}

	// Load saved theme safely
	window.addEventListener("DOMContentLoaded", function(){
	  let saved = localStorage.getItem("theme");
	  if(saved === "light"){
	    document.body.classList.add("light-mode");
	  }
	});

</script>
</body>
</html>
