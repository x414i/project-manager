#!/bin/bash
# ============================================================
#  setup.sh — Project Manager (الإصدار الكامل)
#  شغّله في أي مجلد: bash setup.sh
# ============================================================
set -e

echo "🚀 إنشاء مشروع Project Manager الكامل..."
mkdir -p project-manager/{css,js,data}
cd project-manager

# ─── data ────────────────────────────────────────────────────
cat > data/users.json << 'JSON'
[
  {"id":1,"name":"علي المبروك","role":"employee","email":"ali@example.com","password":"1234","personal_info":{"phone":"00218911000001","address":"مصراتة، ليبيا"}},
  {"id":2,"name":"سارة القذافي","role":"manager","email":"sara@example.com","password":"1234","personal_info":{"phone":"00218912000002","address":"طرابلس، ليبيا"}},
  {"id":3,"name":"Admin","role":"admin","email":"admin@example.com","password":"admin123","personal_info":{"phone":"","address":""}}
]
JSON

cat > data/projects.json << 'JSON'
[
  {"id":101,"title":"تصميم موقع الشركة","description":"إعادة تصميم الموقع الرسمي بواجهة حديثة","assigned_to":[1],"status":"In Progress","priority":"high","created_by":2,"created_at":"2026-03-28","deadline":"2026-04-30","history":[{"status":"Created","by":"sara@example.com","date":"2026-03-28"}]},
  {"id":102,"title":"تطوير تطبيق الجوال","description":"بناء تطبيق iOS وAndroid للعملاء","assigned_to":[1],"status":"Review","priority":"urgent","created_by":2,"created_at":"2026-03-25","deadline":"2026-05-15","history":[{"status":"Created","by":"sara@example.com","date":"2026-03-25"},{"status":"Review","by":"ali@example.com","date":"2026-03-29"}]},
  {"id":103,"title":"نظام إدارة المخزون","description":"بناء لوحة تتبع المخزون والمنتجات","assigned_to":[1],"status":"Done","priority":"normal","created_by":2,"created_at":"2026-03-10","deadline":"2026-03-25","history":[{"status":"Created","by":"sara@example.com","date":"2026-03-10"},{"status":"Done","by":"ali@example.com","date":"2026-03-24"}]},
  {"id":104,"title":"واجهة API الخارجية","description":"تطوير REST API للتكامل مع أنظمة الشركاء","assigned_to":[1],"status":"Blocked","priority":"high","created_by":2,"created_at":"2026-03-20","deadline":"2026-04-10","history":[{"status":"Created","by":"sara@example.com","date":"2026-03-20"},{"status":"Blocked","by":"ali@example.com","date":"2026-03-28"}]}
]
JSON

echo "[]" > data/logs.json
echo "✅ data/ جاهز"


# ─── css/style.css ──
cat > css/style.css << 'FILEEOF_CSS_STYLE_CSS'
/* ============================================================
   style.css — Project Manager — المرحلة 6
   ============================================================ */

*, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }

/* ─── المتغيرات ─────────────────────────────────────────────── */
:root {
  --primary:    #4f46e5;
  --primary-dk: #3730a3;
  --primary-lt: #ede9fe;
  --accent:     #06b6d4;
  --bg:         #f1f5f9;
  --surface:    #ffffff;
  --border:     #e2e8f0;
  --text:       #1e293b;
  --muted:      #64748b;
  --danger:     #ef4444;
  --danger-lt:  #fee2e2;
  --success:    #22c55e;
  --success-lt: #dcfce7;
  --warning:    #f59e0b;
  --warning-lt: #fef3c7;
  --info:       #3b82f6;
  --info-lt:    #dbeafe;
  --radius-sm:  6px;
  --radius:     10px;
  --radius-lg:  14px;
  --shadow-sm:  0 1px 4px rgba(0,0,0,.06);
  --shadow:     0 2px 12px rgba(0,0,0,.08);
  --shadow-lg:  0 8px 32px rgba(0,0,0,.12);
  --transition: .18s ease;
}

/* Dark Mode */
@media (prefers-color-scheme: dark) {
  :root {
    --bg:       #0f172a;
    --surface:  #1e293b;
    --border:   #334155;
    --text:     #f1f5f9;
    --muted:    #94a3b8;
    --primary-lt: #312e81;
  }
}

body {
  font-family: 'Segoe UI', Tahoma, Arial, sans-serif;
  background: var(--bg);
  color: var(--text);
  direction: rtl;
  font-size: 15px;
  line-height: 1.6;
}

/* ─── Scrollbar ──────────────────────────────────────────────── */
::-webkit-scrollbar { width: 6px; height: 6px; }
::-webkit-scrollbar-track { background: transparent; }
::-webkit-scrollbar-thumb { background: var(--border); border-radius: 99px; }

/* ─── Buttons ────────────────────────────────────────────────── */
.btn {
  display: inline-flex; align-items: center; gap: 7px;
  padding: 9px 20px; border-radius: var(--radius);
  border: none; cursor: pointer; font-size: 14px; font-weight: 600;
  transition: all var(--transition); white-space: nowrap;
}
.btn:active { transform: scale(.97); }
.btn-primary  { background: var(--primary); color: #fff; }
.btn-primary:hover  { background: var(--primary-dk); }
.btn-danger   { background: var(--danger);  color: #fff; }
.btn-danger:hover   { background: #dc2626; }
.btn-success  { background: var(--success); color: #fff; }
.btn-outline  { background: transparent; border: 1.5px solid var(--border); color: var(--text); }
.btn-outline:hover  { border-color: var(--primary); color: var(--primary); background: var(--primary-lt); }
.btn-ghost    { background: transparent; border: none; color: var(--muted); padding: 6px 10px; }
.btn-ghost:hover    { color: var(--primary); background: var(--primary-lt); }
.btn-sm       { padding: 5px 12px; font-size: 13px; }
.btn-icon     { padding: 7px; border-radius: var(--radius-sm); }

/* ─── Forms ──────────────────────────────────────────────────── */
input, select, textarea {
  width: 100%; padding: 10px 14px;
  border: 1.5px solid var(--border);
  border-radius: var(--radius); font-size: 14px;
  background: var(--surface); color: var(--text);
  transition: border var(--transition); outline: none;
  font-family: inherit;
}
input:focus, select:focus, textarea:focus { border-color: var(--primary); box-shadow: 0 0 0 3px rgba(79,70,229,.12); }
label { display: block; font-size: 13px; font-weight: 600; color: var(--muted); margin-bottom: 6px; }
.form-group { margin-bottom: 18px; }
.form-row { display: grid; grid-template-columns: 1fr 1fr; gap: 16px; }

/* Search input */
.search-wrap { position: relative; }
.search-wrap input { padding-right: 38px; }
.search-wrap .search-icon { position: absolute; right: 12px; top: 50%; transform: translateY(-50%); color: var(--muted); font-size: 16px; pointer-events: none; }

/* ─── Badges ─────────────────────────────────────────────────── */
.badge { display: inline-flex; align-items: center; gap: 5px; padding: 4px 12px; border-radius: 99px; font-size: 12px; font-weight: 700; letter-spacing: .02em; }
.badge::before { content: ''; width: 7px; height: 7px; border-radius: 50%; background: currentColor; opacity: .7; }
.badge-progress { background: var(--warning-lt); color: #92400e; }
.badge-review   { background: var(--info-lt);    color: #1e40af; }
.badge-done     { background: var(--success-lt); color: #166534; }
.badge-blocked  { background: var(--danger-lt);  color: #991b1b; }
.badge-neutral  { background: var(--border);     color: var(--muted); }

/* Role badges */
.role-badge { display: inline-block; padding: 2px 10px; border-radius: 99px; font-size: 11px; font-weight: 700; }
.role-employee { background: #e0f2fe; color: #075985; }
.role-manager  { background: #fce7f3; color: #9d174d; }
.role-admin    { background: #f3e8ff; color: #6b21a8; }

/* ─── Cards ──────────────────────────────────────────────────── */
.card {
  background: var(--surface);
  border: 1px solid var(--border);
  border-radius: var(--radius-lg);
  padding: 22px 24px;
  box-shadow: var(--shadow-sm);
}
.card-header { display: flex; align-items: center; justify-content: space-between; margin-bottom: 18px; }
.card-title  { font-size: 15px; font-weight: 700; }

/* Stat cards */
.stat-card { background: var(--surface); border: 1px solid var(--border); border-radius: var(--radius-lg); padding: 20px; box-shadow: var(--shadow-sm); }
.stat-card .stat-icon { font-size: 24px; margin-bottom: 10px; }
.stat-card .stat-num  { font-size: 30px; font-weight: 800; line-height: 1; }
.stat-card .stat-lbl  { font-size: 13px; color: var(--muted); margin-top: 5px; }
.stat-card .stat-change { font-size: 12px; font-weight: 600; margin-top: 8px; }
.stat-card.primary { border-top: 3px solid var(--primary); }
.stat-card.warning { border-top: 3px solid var(--warning); }
.stat-card.info    { border-top: 3px solid var(--info); }
.stat-card.success { border-top: 3px solid var(--success); }

/* ─── Table ──────────────────────────────────────────────────── */
.table-wrap { background: var(--surface); border: 1px solid var(--border); border-radius: var(--radius-lg); overflow: hidden; box-shadow: var(--shadow-sm); }
.table-toolbar { display: flex; align-items: center; gap: 12px; padding: 16px 20px; border-bottom: 1px solid var(--border); flex-wrap: wrap; }
.table-toolbar .toolbar-title { font-weight: 700; font-size: 15px; flex: 1; }

table { width: 100%; border-collapse: collapse; font-size: 14px; }
th {
  background: var(--bg); padding: 12px 18px;
  text-align: right; font-weight: 700; color: var(--muted);
  font-size: 12px; letter-spacing: .04em; text-transform: uppercase;
  border-bottom: 1px solid var(--border); white-space: nowrap;
}
td { padding: 15px 18px; border-bottom: 1px solid var(--border); vertical-align: middle; }
tr:last-child td { border-bottom: none; }
tbody tr { transition: background var(--transition); }
tbody tr:hover td { background: #f8faff; }
.td-actions { display: flex; gap: 6px; align-items: center; }

/* ─── Sidebar ────────────────────────────────────────────────── */
.sidebar {
  width: 250px; background: var(--surface);
  border-left: 1px solid var(--border);
  padding: 0; display: flex; flex-direction: column;
  position: fixed; height: 100vh; right: 0; top: 0;
  z-index: 100; box-shadow: var(--shadow);
}
.sidebar-header { padding: 22px 20px 16px; border-bottom: 1px solid var(--border); }
.sidebar-logo { font-size: 17px; font-weight: 800; color: var(--primary); display: flex; align-items: center; gap: 8px; }
.sidebar-logo .logo-icon { background: var(--primary); color: #fff; width: 32px; height: 32px; border-radius: var(--radius-sm); display: flex; align-items: center; justify-content: center; font-size: 16px; }

.sidebar-nav { padding: 12px 10px; flex: 1; overflow-y: auto; }
.nav-section-title { font-size: 10px; font-weight: 800; color: var(--muted); letter-spacing: .08em; text-transform: uppercase; padding: 8px 10px 4px; }
.nav-item {
  display: flex; align-items: center; gap: 10px;
  padding: 10px 12px; border-radius: var(--radius); cursor: pointer;
  font-size: 14px; font-weight: 500; color: var(--muted);
  transition: all var(--transition); margin-bottom: 2px; user-select: none;
}
.nav-item .nav-icon { font-size: 17px; width: 22px; text-align: center; flex-shrink: 0; }
.nav-item:hover  { background: var(--primary-lt); color: var(--primary); }
.nav-item.active { background: var(--primary-lt); color: var(--primary); font-weight: 700; }
.nav-item .nav-badge { margin-right: auto; background: var(--primary); color: #fff; font-size: 10px; font-weight: 800; padding: 1px 7px; border-radius: 99px; }

.sidebar-footer { padding: 14px 14px 18px; border-top: 1px solid var(--border); }
.user-card { display: flex; align-items: center; gap: 10px; padding: 10px; border-radius: var(--radius); background: var(--bg); }
.user-avatar { width: 36px; height: 36px; border-radius: 50%; background: var(--primary); color: #fff; display: flex; align-items: center; justify-content: center; font-weight: 800; font-size: 14px; flex-shrink: 0; }
.user-name { font-size: 13px; font-weight: 700; }
.user-role { font-size: 11px; color: var(--muted); }
.btn-logout { display: flex; align-items: center; gap: 6px; width: 100%; margin-top: 8px; justify-content: center; color: var(--danger); border-color: var(--danger-lt); }
.btn-logout:hover { background: var(--danger-lt); border-color: var(--danger); }

/* ─── Main Layout ────────────────────────────────────────────── */
body { display: flex; }
.main { margin-right: 250px; padding: 32px; flex: 1; min-height: 100vh; }

.page { display: none; animation: fadeIn .2s ease; }
.page.active { display: block; }
@keyframes fadeIn { from { opacity: 0; transform: translateY(6px); } to { opacity: 1; transform: translateY(0); } }

.page-header { display: flex; align-items: center; justify-content: space-between; margin-bottom: 26px; flex-wrap: wrap; gap: 12px; }
.page-title  { font-size: 24px; font-weight: 800; }
.page-subtitle { font-size: 14px; color: var(--muted); margin-top: 2px; }

.stats-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(180px, 1fr)); gap: 16px; margin-bottom: 26px; }

/* ─── Filter Bar ─────────────────────────────────────────────── */
.filter-bar { display: flex; gap: 10px; flex-wrap: wrap; align-items: center; }
.filter-btn { padding: 6px 14px; border-radius: 99px; border: 1.5px solid var(--border); background: transparent; color: var(--muted); font-size: 13px; font-weight: 600; cursor: pointer; transition: all var(--transition); }
.filter-btn:hover { border-color: var(--primary); color: var(--primary); }
.filter-btn.active { background: var(--primary); border-color: var(--primary); color: #fff; }

/* ─── Project History Modal ──────────────────────────────────── */
.modal-overlay { display: none; position: fixed; inset: 0; background: rgba(0,0,0,.45); z-index: 200; align-items: center; justify-content: center; }
.modal-overlay.open { display: flex; }
.modal { background: var(--surface); border-radius: var(--radius-lg); padding: 28px; width: 100%; max-width: 520px; box-shadow: var(--shadow-lg); max-height: 90vh; overflow-y: auto; }
.modal-header { display: flex; align-items: center; justify-content: space-between; margin-bottom: 20px; }
.modal-title  { font-size: 17px; font-weight: 800; }
.modal-close  { background: none; border: none; font-size: 20px; cursor: pointer; color: var(--muted); padding: 4px; border-radius: var(--radius-sm); }
.modal-close:hover { background: var(--border); color: var(--text); }

/* Timeline */
.timeline { position: relative; padding-right: 20px; }
.timeline::before { content: ''; position: absolute; right: 6px; top: 0; bottom: 0; width: 2px; background: var(--border); }
.timeline-item { position: relative; margin-bottom: 18px; padding-right: 24px; }
.timeline-item::before { content: ''; position: absolute; right: -1px; top: 5px; width: 10px; height: 10px; border-radius: 50%; background: var(--primary); border: 2px solid var(--surface); }
.timeline-status { font-weight: 700; font-size: 14px; }
.timeline-meta   { font-size: 12px; color: var(--muted); margin-top: 2px; }

/* ─── Kanban ─────────────────────────────────────────────────── */
.kanban-board { display: grid; grid-template-columns: repeat(4, 1fr); gap: 16px; }
.kanban-col { background: var(--bg); border-radius: var(--radius-lg); padding: 14px; min-height: 400px; }
.kanban-col-header { display: flex; align-items: center; justify-content: space-between; margin-bottom: 14px; }
.kanban-col-title  { font-size: 13px; font-weight: 800; text-transform: uppercase; letter-spacing: .05em; color: var(--muted); }
.kanban-count { background: var(--border); color: var(--muted); font-size: 11px; font-weight: 800; padding: 1px 8px; border-radius: 99px; }

.kanban-card {
  background: var(--surface); border: 1px solid var(--border);
  border-radius: var(--radius); padding: 14px 16px;
  margin-bottom: 10px; cursor: grab; box-shadow: var(--shadow-sm);
  transition: all var(--transition);
}
.kanban-card:hover { box-shadow: var(--shadow); transform: translateY(-1px); }
.kanban-card.dragging { opacity: .5; cursor: grabbing; }
.kanban-col.drag-over { background: var(--primary-lt); border: 2px dashed var(--primary); }
.kanban-card-title { font-size: 13px; font-weight: 700; margin-bottom: 6px; }
.kanban-card-desc  { font-size: 12px; color: var(--muted); margin-bottom: 10px; line-height: 1.5; }
.kanban-card-meta  { display: flex; align-items: center; justify-content: space-between; }
.kanban-assignee   { display: flex; align-items: center; gap: 5px; font-size: 12px; color: var(--muted); }
.kanban-avatar     { width: 22px; height: 22px; border-radius: 50%; background: var(--primary-lt); color: var(--primary); display: flex; align-items: center; justify-content: center; font-size: 10px; font-weight: 800; }

/* ─── Toast Notifications ────────────────────────────────────── */
#toast-container { position: fixed; bottom: 24px; left: 24px; z-index: 999; display: flex; flex-direction: column; gap: 10px; }
.toast {
  display: flex; align-items: center; gap: 12px;
  padding: 14px 18px; border-radius: var(--radius); font-size: 14px; font-weight: 500;
  box-shadow: var(--shadow-lg); animation: slideIn .3s ease;
  min-width: 280px; max-width: 380px;
}
.toast-success { background: var(--success-lt); color: #166534; border-right: 4px solid var(--success); }
.toast-error   { background: var(--danger-lt);  color: #991b1b; border-right: 4px solid var(--danger); }
.toast-info    { background: var(--info-lt);    color: #1e40af; border-right: 4px solid var(--info); }
.toast .toast-icon { font-size: 18px; }
.toast .toast-close { margin-right: auto; background: none; border: none; cursor: pointer; color: inherit; opacity: .6; font-size: 16px; }
@keyframes slideIn { from { opacity: 0; transform: translateX(-20px); } to { opacity: 1; transform: translateX(0); } }
@keyframes slideOut { to { opacity: 0; transform: translateX(-20px); } }

/* ─── Empty State ────────────────────────────────────────────── */
.empty-state { text-align: center; padding: 60px 24px; color: var(--muted); }
.empty-state .empty-icon { font-size: 48px; margin-bottom: 14px; }
.empty-state h3 { font-size: 17px; font-weight: 700; color: var(--text); margin-bottom: 6px; }
.empty-state p  { font-size: 14px; margin-bottom: 20px; }

/* ─── Responsive ─────────────────────────────────────────────── */
@media (max-width: 900px) {
  .sidebar { width: 200px; }
  .main { margin-right: 200px; padding: 20px; }
  .kanban-board { grid-template-columns: repeat(2, 1fr); }
}
@media (max-width: 640px) {
  .sidebar { display: none; }
  .main { margin-right: 0; padding: 16px; }
  .kanban-board { grid-template-columns: 1fr; }
  .form-row { grid-template-columns: 1fr; }
}

FILEEOF_CSS_STYLE_CSS
echo "✅ css/style.css جاهز"

# ─── index.html ──
cat > index.html << 'FILEEOF_INDEX_HTML'
<!DOCTYPE html>
<html lang="ar" dir="rtl">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>تسجيل الدخول — Project Manager</title>
  <link rel="stylesheet" href="css/style.css">
  <style>
    body {
      display: flex; align-items: center; justify-content: center;
      min-height: 100vh; margin: 0;
      background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    }
    .login-wrap {
      display: flex; gap: 0; border-radius: 20px;
      overflow: hidden; box-shadow: 0 24px 64px rgba(0,0,0,.3);
      width: 100%; max-width: 820px; min-height: 500px;
    }
    .login-brand {
      background: rgba(255,255,255,.12); backdrop-filter: blur(10px);
      padding: 48px 40px; flex: 1; color: #fff;
      display: flex; flex-direction: column; justify-content: center;
    }
    .login-brand h1 { font-size: 28px; font-weight: 800; margin-bottom: 12px; }
    .login-brand p  { font-size: 15px; opacity: .85; line-height: 1.7; margin-bottom: 28px; }
    .brand-feature  { display: flex; align-items: center; gap: 10px; margin-bottom: 12px; font-size: 14px; opacity: .9; }
    .brand-feature span { font-size: 20px; }

    .login-card {
      background: var(--surface, #fff); padding: 48px 40px;
      width: 380px; flex-shrink: 0;
      display: flex; flex-direction: column; justify-content: center;
    }
    .login-card h2 { font-size: 22px; font-weight: 800; margin-bottom: 6px; color: var(--text, #1e293b); }
    .login-card .sub { font-size: 14px; color: var(--muted, #64748b); margin-bottom: 30px; }

    .error-msg { background: var(--danger-lt, #fee2e2); color: #991b1b; padding: 10px 14px; border-radius: 8px; font-size: 13px; margin-top: 14px; display: none; border-right: 3px solid var(--danger, #ef4444); }

    .demo-accounts { margin-top: 24px; border-top: 1px solid var(--border, #e2e8f0); padding-top: 18px; }
    .demo-title { font-size: 12px; font-weight: 700; color: var(--muted,#64748b); text-transform: uppercase; letter-spacing: .05em; margin-bottom: 10px; }
    .demo-btn { display: flex; align-items: center; gap: 8px; width: 100%; padding: 8px 12px; margin-bottom: 6px; border: 1px solid var(--border,#e2e8f0); border-radius: 8px; background: transparent; cursor: pointer; font-size: 13px; text-align: right; transition: all .15s; color: var(--text,#1e293b); }
    .demo-btn:hover { background: var(--primary-lt, #ede9fe); border-color: var(--primary,#4f46e5); color: var(--primary,#4f46e5); }
    .demo-btn .demo-role { font-weight: 700; flex: 1; }
    .demo-btn .demo-email { font-size: 11px; color: var(--muted,#64748b); }

    @media (max-width: 700px) {
      .login-wrap { flex-direction: column; max-width: 400px; min-height: auto; }
      .login-brand { padding: 32px 28px; }
      .login-card  { width: 100%; padding: 32px 28px; }
    }
  </style>
</head>
<body>
  <div class="login-wrap">
    <!-- Brand Side -->
    <div class="login-brand">
      <div style="font-size:40px;margin-bottom:16px">📋</div>
      <h1>Project Manager</h1>
      <p>نظام إدارة المشاريع الداخلية للفرق والموظفين</p>
      <div class="brand-feature"><span>🗂</span> تتبع المشاريع بحالاتها المختلفة</div>
      <div class="brand-feature"><span>🎯</span> Kanban Board تفاعلي بالسحب والإفلات</div>
      <div class="brand-feature"><span>📊</span> إحصائيات وتقارير فورية</div>
      <div class="brand-feature"><span>📤</span> تصدير البيانات بصيغة CSV و JSON</div>
      <div class="brand-feature"><span>📜</span> سجل كامل لجميع النشاطات</div>
    </div>

    <!-- Login Card -->
    <div class="login-card">
      <h2>مرحباً 👋</h2>
      <p class="sub">سجّل دخولك للوصول إلى لوحة التحكم</p>

      <div class="form-group">
        <label for="email">البريد الإلكتروني</label>
        <input type="email" id="email" placeholder="example@email.com" autocomplete="email">
      </div>
      <div class="form-group">
        <label for="password">كلمة المرور</label>
        <input type="password" id="password" placeholder="••••••••" autocomplete="current-password"
               onkeydown="if(event.key==='Enter') handleLogin()">
      </div>

      <button class="btn btn-primary" style="width:100%;justify-content:center;padding:12px" onclick="handleLogin()">
        دخول ←
      </button>
      <p class="error-msg" id="error-msg"></p>

      <!-- Demo Accounts -->
      <div class="demo-accounts">
        <div class="demo-title">حسابات تجريبية</div>
        <button class="demo-btn" onclick="fillDemo('ali@example.com','1234')">
          <span>👷</span>
          <span class="demo-role">موظف</span>
          <span class="demo-email">ali@example.com / 1234</span>
        </button>
        <button class="demo-btn" onclick="fillDemo('sara@example.com','1234')">
          <span>👔</span>
          <span class="demo-role">مدير</span>
          <span class="demo-email">sara@example.com / 1234</span>
        </button>
        <button class="demo-btn" onclick="fillDemo('admin@example.com','admin123')">
          <span>⚙️</span>
          <span class="demo-role">مبرمج أعلى</span>
          <span class="demo-email">admin@example.com / admin123</span>
        </button>
      </div>
    </div>
  </div>

  <script src="js/app.js"></script>
  <script>
    function fillDemo(email, pass) {
      document.getElementById('email').value    = email;
      document.getElementById('password').value = pass;
    }
  </script>
</body>
</html>

FILEEOF_INDEX_HTML
echo "✅ index.html جاهز"

# ─── dashboard.html ──
cat > dashboard.html << 'FILEEOF_DASHBOARD_HTML'
<!DOCTYPE html>
<html lang="ar" dir="rtl">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>لوحة التحكم — Project Manager</title>
  <link rel="stylesheet" href="css/style.css">
</head>
<body>

<!-- ═══════════════════════════════ SIDEBAR ═══════════════════════════════ -->
<aside class="sidebar">
  <div class="sidebar-header">
    <div class="sidebar-logo">
      <div class="logo-icon">📋</div>
      Project Manager
    </div>
  </div>

  <nav class="sidebar-nav">
    <div class="nav-section-title">القائمة</div>
    <div class="nav-item active" id="nav-projects" onclick="showPage('projects',this)">
      <span class="nav-icon">🗂</span> المشاريع
      <span class="nav-badge" id="badge-projects">0</span>
    </div>
    <div class="nav-item" id="nav-kanban" onclick="showPage('kanban',this)">
      <span class="nav-icon">🎯</span> Kanban Board
    </div>
    <div class="nav-item" id="nav-add-project" style="display:none" onclick="showPage('add-project',this)">
      <span class="nav-icon">➕</span> إضافة مشروع
    </div>
    <div class="nav-item" id="nav-employees" style="display:none" onclick="showPage('employees',this)">
      <span class="nav-icon">👥</span> الموظفون
    </div>

    <div class="nav-section-title" style="margin-top:10px">الإدارة</div>
    <div class="nav-item" id="nav-logs" style="display:none" onclick="showPage('logs',this)">
      <span class="nav-icon">📜</span> السجلات
    </div>
    <div class="nav-item" id="nav-export" style="display:none" onclick="showPage('export',this)">
      <span class="nav-icon">📤</span> تصدير البيانات
    </div>
    <div class="nav-item" onclick="showPage('profile',this)">
      <span class="nav-icon">👤</span> الملف الشخصي
    </div>
  </nav>

  <div class="sidebar-footer">
    <div class="user-card">
      <div class="user-avatar" id="sidebar-avatar">—</div>
      <div>
        <div class="user-name" id="sidebar-name">—</div>
        <div class="user-role" id="sidebar-role">—</div>
      </div>
    </div>
    <button class="btn btn-outline btn-logout" onclick="logout()">🚪 تسجيل خروج</button>
  </div>
</aside>

<!-- ═══════════════════════════════ MAIN ═════════════════════════════════ -->
<main class="main">

  <!-- ── صفحة المشاريع ─────────────────────────────────────────────────── -->
  <div class="page active" id="page-projects">
    <div class="page-header">
      <div>
        <div class="page-title">المشاريع</div>
        <div class="page-subtitle" id="projects-subtitle">جميع المشاريع</div>
      </div>
      <div style="display:flex;gap:10px;flex-wrap:wrap">
        <button class="btn btn-outline btn-sm" onclick="exportCSV()">📥 تصدير CSV</button>
      </div>
    </div>

    <div class="stats-grid" id="stats-grid"></div>

    <div class="table-wrap">
      <div class="table-toolbar">
        <span class="toolbar-title">قائمة المشاريع</span>
        <div class="search-wrap" style="width:220px">
          <span class="search-icon">🔍</span>
          <input type="text" id="search-input" placeholder="بحث عن مشروع..." oninput="applyFilters()">
        </div>
        <div class="filter-bar">
          <button class="filter-btn active" data-filter="all"         onclick="setFilter('all',this)">الكل</button>
          <button class="filter-btn" data-filter="In Progress" onclick="setFilter('In Progress',this)">قيد التنفيذ</button>
          <button class="filter-btn" data-filter="Review"      onclick="setFilter('Review',this)">مراجعة</button>
          <button class="filter-btn" data-filter="Done"        onclick="setFilter('Done',this)">مكتمل</button>
          <button class="filter-btn" data-filter="Blocked"     onclick="setFilter('Blocked',this)">محظور</button>
        </div>
      </div>
      <table>
        <thead>
          <tr>
            <th>المشروع</th>
            <th>الحالة</th>
            <th>المسؤول</th>
            <th>تاريخ الإنشاء</th>
            <th>إجراءات</th>
          </tr>
        </thead>
        <tbody id="projects-table"></tbody>
      </table>
    </div>
  </div>

  <!-- ── Kanban Board ───────────────────────────────────────────────────── -->
  <div class="page" id="page-kanban">
    <div class="page-header">
      <div>
        <div class="page-title">Kanban Board</div>
        <div class="page-subtitle">اسحب المشاريع بين الأعمدة لتغيير الحالة</div>
      </div>
    </div>
    <div class="kanban-board" id="kanban-board"></div>
  </div>

  <!-- ── إضافة مشروع ─────────────────────────────────────────────────── -->
  <div class="page" id="page-add-project">
    <div class="page-header">
      <div>
        <div class="page-title">إضافة مشروع جديد</div>
        <div class="page-subtitle">أملأ التفاصيل وعيّن الموظف المسؤول</div>
      </div>
    </div>
    <div class="card" style="max-width:600px">
      <div class="form-group">
        <label>اسم المشروع *</label>
        <input type="text" id="new-title" placeholder="مثال: تصميم موقع الشركة">
      </div>
      <div class="form-group">
        <label>الوصف</label>
        <textarea id="new-desc" rows="3" placeholder="وصف مختصر للمشروع وأهدافه..."></textarea>
      </div>
      <div class="form-row">
        <div class="form-group">
          <label>تعيين لموظف</label>
          <select id="new-assignee"></select>
        </div>
        <div class="form-group">
          <label>الأولوية</label>
          <select id="new-priority">
            <option value="normal">عادية</option>
            <option value="high">عالية</option>
            <option value="urgent">عاجلة</option>
          </select>
        </div>
      </div>
      <div class="form-group">
        <label>تاريخ التسليم (اختياري)</label>
        <input type="date" id="new-deadline">
      </div>
      <div style="display:flex;gap:10px">
        <button class="btn btn-primary" onclick="addProject()">💾 حفظ المشروع</button>
        <button class="btn btn-outline" onclick="clearAddForm()">🗑 مسح</button>
      </div>
    </div>
  </div>

  <!-- ── الموظفون (مدير/أدمن) ──────────────────────────────────────────── -->
  <div class="page" id="page-employees">
    <div class="page-header">
      <div class="page-title">الموظفون</div>
    </div>
    <div class="table-wrap">
      <table>
        <thead><tr><th>الاسم</th><th>الدور</th><th>البريد</th><th>المشاريع النشطة</th><th>الهاتف</th></tr></thead>
        <tbody id="employees-table"></tbody>
      </table>
    </div>
  </div>

  <!-- ── السجلات (أدمن) ────────────────────────────────────────────────── -->
  <div class="page" id="page-logs">
    <div class="page-header">
      <div class="page-title">سجل النشاطات</div>
      <div style="display:flex;gap:10px">
        <button class="btn btn-outline btn-sm" onclick="clearLogs()">🗑 مسح السجلات</button>
        <button class="btn btn-outline btn-sm" onclick="exportLogsCSV()">📥 تصدير CSV</button>
      </div>
    </div>
    <div class="table-wrap">
      <div class="table-toolbar">
        <span class="toolbar-title">جميع النشاطات</span>
        <div class="search-wrap" style="width:220px">
          <span class="search-icon">🔍</span>
          <input type="text" id="logs-search" placeholder="بحث في السجلات..." oninput="renderLogsTable()">
        </div>
      </div>
      <table>
        <thead><tr><th>المستخدم</th><th>الإجراء</th><th>رقم المشروع</th><th>التاريخ والوقت</th></tr></thead>
        <tbody id="logs-table"></tbody>
      </table>
    </div>
  </div>

  <!-- ── تصدير البيانات (أدمن) ──────────────────────────────────────────── -->
  <div class="page" id="page-export">
    <div class="page-header">
      <div class="page-title">تصدير البيانات</div>
      <div class="page-subtitle">حمّل نسخ من بيانات النظام</div>
    </div>
    <div style="display:grid;grid-template-columns:repeat(auto-fit,minmax(260px,1fr));gap:20px;max-width:860px">
      <div class="card">
        <div style="font-size:36px;margin-bottom:12px">📊</div>
        <div class="card-title">تقرير المشاريع</div>
        <p style="font-size:13px;color:var(--muted);margin:8px 0 16px">جميع المشاريع مع حالاتها والموظفين المسؤولين</p>
        <button class="btn btn-primary btn-sm" onclick="exportCSV()">تحميل CSV</button>
      </div>
      <div class="card">
        <div style="font-size:36px;margin-bottom:12px">👥</div>
        <div class="card-title">تقرير الموظفين</div>
        <p style="font-size:13px;color:var(--muted);margin:8px 0 16px">قائمة الموظفين وعدد مشاريعهم وأدوارهم</p>
        <button class="btn btn-primary btn-sm" onclick="exportUsersCSV()">تحميل CSV</button>
      </div>
      <div class="card">
        <div style="font-size:36px;margin-bottom:12px">📜</div>
        <div class="card-title">سجل النشاطات</div>
        <p style="font-size:13px;color:var(--muted);margin:8px 0 16px">جميع تحركات المستخدمين مرتّبة زمنياً</p>
        <button class="btn btn-primary btn-sm" onclick="exportLogsCSV()">تحميل CSV</button>
      </div>
      <div class="card">
        <div style="font-size:36px;margin-bottom:12px">💾</div>
        <div class="card-title">نسخة احتياطية JSON</div>
        <p style="font-size:13px;color:var(--muted);margin:8px 0 16px">تصدير كامل لجميع البيانات بصيغة JSON</p>
        <button class="btn btn-primary btn-sm" onclick="exportFullBackup()">تحميل JSON</button>
      </div>
    </div>
  </div>

  <!-- ── الملف الشخصي ───────────────────────────────────────────────────── -->
  <div class="page" id="page-profile">
    <div class="page-header">
      <div class="page-title">الملف الشخصي</div>
    </div>
    <div style="display:grid;grid-template-columns:1fr 1fr;gap:24px;max-width:800px">
      <div class="card">
        <div class="card-title" style="margin-bottom:18px">المعلومات الشخصية</div>
        <div class="form-group"><label>الاسم الكامل</label><input type="text" id="profile-name"></div>
        <div class="form-group"><label>البريد الإلكتروني</label><input type="email" id="profile-email" disabled style="opacity:.6"></div>
        <div class="form-group"><label>رقم الهاتف</label><input type="text" id="profile-phone" placeholder="00218..."></div>
        <div class="form-group"><label>العنوان</label><input type="text" id="profile-address" placeholder="المدينة، الدولة"></div>
        <button class="btn btn-primary" onclick="saveProfile()">💾 حفظ التغييرات</button>
      </div>
      <div class="card">
        <div class="card-title" style="margin-bottom:18px">تغيير كلمة المرور</div>
        <div class="form-group"><label>كلمة المرور الحالية</label><input type="password" id="profile-old-pass" placeholder="••••••••"></div>
        <div class="form-group"><label>كلمة المرور الجديدة</label><input type="password" id="profile-new-pass" placeholder="••••••••"></div>
        <div class="form-group"><label>تأكيد كلمة المرور</label><input type="password" id="profile-confirm-pass" placeholder="••••••••"></div>
        <button class="btn btn-primary" onclick="changePassword()">🔒 تحديث كلمة المرور</button>
      </div>
    </div>
  </div>

</main>

<!-- ═══════════════════════════ PROJECT HISTORY MODAL ═════════════════════ -->
<div class="modal-overlay" id="history-modal" onclick="closeModal(event)">
  <div class="modal" onclick="event.stopPropagation()">
    <div class="modal-header">
      <div class="modal-title" id="modal-project-title">تاريخ المشروع</div>
      <button class="modal-close" onclick="closeHistoryModal()">✕</button>
    </div>
    <div id="modal-history-content"></div>
  </div>
</div>

<!-- ═══════════════════════════ DELETE CONFIRM MODAL ═════════════════════ -->
<div class="modal-overlay" id="delete-modal" onclick="closeModal(event)">
  <div class="modal" onclick="event.stopPropagation()" style="max-width:380px">
    <div class="modal-header">
      <div class="modal-title">⚠️ تأكيد الحذف</div>
      <button class="modal-close" onclick="document.getElementById('delete-modal').classList.remove('open')">✕</button>
    </div>
    <p style="font-size:14px;color:var(--muted);margin-bottom:22px">هل أنت متأكد من حذف هذا المشروع؟ لا يمكن التراجع عن هذا الإجراء.</p>
    <div style="display:flex;gap:10px">
      <button class="btn btn-danger" id="confirm-delete-btn">🗑 حذف</button>
      <button class="btn btn-outline" onclick="document.getElementById('delete-modal').classList.remove('open')">إلغاء</button>
    </div>
  </div>
</div>

<!-- ═══════════════════════════ TOAST CONTAINER ═══════════════════════════ -->
<div id="toast-container"></div>

<script src="js/app.js"></script>
</body>
</html>

FILEEOF_DASHBOARD_HTML
echo "✅ dashboard.html جاهز"

# ─── js/app.js ──
cat > js/app.js << 'FILEEOF_JS_APP_JS'
/* ============================================================
   app.js — Project Manager — المراحل 3 → 7
   ============================================================ */

'use strict';

// ─── ثوابت ───────────────────────────────────────────────────
const ROLES = { EMPLOYEE: 'employee', MANAGER: 'manager', ADMIN: 'admin' };

const STATUS_LABELS = {
  'In Progress': 'قيد التنفيذ',
  'Review':      'مراجعة',
  'Done':        'مكتمل',
  'Blocked':     'محظور'
};
const STATUS_BADGE = {
  'In Progress': 'badge-progress',
  'Review':      'badge-review',
  'Done':        'badge-done',
  'Blocked':     'badge-blocked'
};
const STATUS_ORDER = ['In Progress', 'Review', 'Done', 'Blocked'];

// حالة الفلتر الحالية
let currentFilter = 'all';

// ═══════════════════════════════════════════════════════════════
//  تهيئة البيانات
// ═══════════════════════════════════════════════════════════════
function initStorage() {
  if (!localStorage.getItem('users')) {
    localStorage.setItem('users', JSON.stringify([
      { id:1, name:'علي المبروك',   role:'employee', email:'ali@example.com',   password:'1234',     personal_info:{ phone:'00218911000001', address:'مصراتة، ليبيا' } },
      { id:2, name:'سارة القذافي', role:'manager',  email:'sara@example.com',  password:'1234',     personal_info:{ phone:'00218912000002', address:'طرابلس، ليبيا' } },
      { id:3, name:'Admin',          role:'admin',    email:'admin@example.com', password:'admin123', personal_info:{ phone:'', address:'' } }
    ]));
  }
  if (!localStorage.getItem('projects')) {
    localStorage.setItem('projects', JSON.stringify([
      { id:101, title:'تصميم موقع الشركة',     description:'إعادة تصميم الموقع الرسمي بواجهة حديثة',     assigned_to:[1], status:'In Progress', priority:'high',   created_by:2, created_at:'2026-03-28', deadline:'2026-04-30', history:[{ status:'Created', by:'sara@example.com', date:'2026-03-28' }] },
      { id:102, title:'تطوير تطبيق الجوال',   description:'بناء تطبيق iOS وAndroid للعملاء',              assigned_to:[1], status:'Review',      priority:'urgent', created_by:2, created_at:'2026-03-25', deadline:'2026-05-15', history:[{ status:'Created', by:'sara@example.com', date:'2026-03-25' },{ status:'Review', by:'ali@example.com', date:'2026-03-29' }] },
      { id:103, title:'نظام إدارة المخزون',    description:'بناء لوحة تتبع المخزون والمنتجات',             assigned_to:[1], status:'Done',        priority:'normal', created_by:2, created_at:'2026-03-10', deadline:'2026-03-25', history:[{ status:'Created', by:'sara@example.com', date:'2026-03-10' },{ status:'Done', by:'ali@example.com', date:'2026-03-24' }] },
      { id:104, title:'واجهة برمجة API الخارجية', description:'تطوير REST API للتكامل مع أنظمة الشركاء',  assigned_to:[1], status:'Blocked',     priority:'high',   created_by:2, created_at:'2026-03-20', deadline:'2026-04-10', history:[{ status:'Created', by:'sara@example.com', date:'2026-03-20' },{ status:'Blocked', by:'ali@example.com', date:'2026-03-28' }] }
    ]));
  }
  if (!localStorage.getItem('logs')) localStorage.setItem('logs', '[]');
}

// ═══════════════════════════════════════════════════════════════
//  المرحلة 3 — Auth
// ═══════════════════════════════════════════════════════════════
function handleLogin() {
  const email = document.getElementById('email').value.trim();
  const pass  = document.getElementById('password').value.trim();
  if (!email || !pass) { showLoginError('يرجى إدخال البريد وكلمة المرور'); return; }
  initStorage();
  const user = getUsers().find(u => u.email === email && u.password === pass);
  if (!user) { showLoginError('❌ البريد أو كلمة المرور غير صحيحة'); return; }
  sessionStorage.setItem('currentUser', JSON.stringify(user));
  logAction('تسجيل دخول', null, user);
  window.location.href = 'dashboard.html';
}

function showLoginError(msg) {
  const el = document.getElementById('error-msg');
  if (el) { el.textContent = msg; el.style.display = 'block'; }
}

function logout() {
  logAction('تسجيل خروج', null);
  sessionStorage.removeItem('currentUser');
  window.location.href = 'index.html';
}

function getCurrentUser() {
  const r = sessionStorage.getItem('currentUser');
  return r ? JSON.parse(r) : null;
}

function requireAuth() {
  const u = getCurrentUser();
  if (!u) { window.location.href = 'index.html'; return null; }
  return u;
}

// ═══════════════════════════════════════════════════════════════
//  Dashboard Init
// ═══════════════════════════════════════════════════════════════
function initDashboard() {
  initStorage();
  const user = requireAuth();
  if (!user) return;

  // Sidebar
  const initials = user.name.trim().split(' ').map(w => w[0]).slice(0,2).join('');
  document.getElementById('sidebar-avatar').textContent = initials;
  document.getElementById('sidebar-name').textContent   = user.name;
  document.getElementById('sidebar-role').textContent   = { employee:'موظف', manager:'مدير', admin:'مبرمج أعلى' }[user.role] || user.role;

  // قائمة حسب الدور
  if (user.role === ROLES.MANAGER || user.role === ROLES.ADMIN) {
    document.getElementById('nav-add-project').style.display = 'flex';
    document.getElementById('nav-employees').style.display   = 'flex';
  }
  if (user.role === ROLES.ADMIN) {
    document.getElementById('nav-logs').style.display   = 'flex';
    document.getElementById('nav-export').style.display = 'flex';
  }

  // تحميل الصفحات
  loadProjectsPage(user);
  loadKanbanPage(user);
  loadProfilePage(user);
  loadLogsPage();
  loadEmployeesPage();
  populateAssigneeSelect();
  updateProjectsBadge(user);
}

// ─── التنقل ──────────────────────────────────────────────────
function showPage(name, el) {
  document.querySelectorAll('.page').forEach(p => p.classList.remove('active'));
  document.querySelectorAll('.nav-item').forEach(n => n.classList.remove('active'));
  document.getElementById('page-' + name).classList.add('active');
  if (el) el.classList.add('active');

  // إعادة تحميل ما يحتاج تحديثاً
  const user = getCurrentUser();
  if (name === 'kanban')    loadKanbanPage(user);
  if (name === 'logs')      loadLogsPage();
  if (name === 'employees') loadEmployeesPage();
}

function updateProjectsBadge(user) {
  const count = getProjectsForUser(user).length;
  const badge = document.getElementById('badge-projects');
  if (badge) badge.textContent = count;
}

// ═══════════════════════════════════════════════════════════════
//  المرحلة 4 — المشاريع
// ═══════════════════════════════════════════════════════════════
function getProjectsForUser(user) {
  const all = getProjects();
  return user.role === ROLES.EMPLOYEE ? all.filter(p => p.assigned_to.includes(user.id)) : all;
}

function loadProjectsPage(user) {
  const projects = getProjectsForUser(user);
  renderStats(projects);
  applyFilters();
  const sub = document.getElementById('projects-subtitle');
  if (sub) sub.textContent = user.role === ROLES.EMPLOYEE ? 'مشاريعك المعيّنة' : 'جميع المشاريع في النظام';
}

// ─── فلتر وبحث ──────────────────────────────────────────────
function setFilter(filter, btn) {
  currentFilter = filter;
  document.querySelectorAll('.filter-btn').forEach(b => b.classList.remove('active'));
  if (btn) btn.classList.add('active');
  applyFilters();
}

function applyFilters() {
  const user     = getCurrentUser();
  const search   = (document.getElementById('search-input')?.value || '').trim().toLowerCase();
  let   projects = getProjectsForUser(user);

  if (currentFilter !== 'all') projects = projects.filter(p => p.status === currentFilter);
  if (search) projects = projects.filter(p =>
    p.title.toLowerCase().includes(search) || p.description.toLowerCase().includes(search)
  );
  renderProjectsTable(projects);
}

// ─── إحصائيات ────────────────────────────────────────────────
function renderStats(projects) {
  const grid = document.getElementById('stats-grid');
  if (!grid) return;
  const c = { 'In Progress':0, 'Review':0, 'Done':0, 'Blocked':0 };
  projects.forEach(p => { if (c[p.status] !== undefined) c[p.status]++; });
  grid.innerHTML = `
    <div class="stat-card primary">
      <div class="stat-icon">📋</div>
      <div class="stat-num">${projects.length}</div>
      <div class="stat-lbl">إجمالي المشاريع</div>
    </div>
    <div class="stat-card warning">
      <div class="stat-icon">⚙️</div>
      <div class="stat-num">${c['In Progress']}</div>
      <div class="stat-lbl">قيد التنفيذ</div>
    </div>
    <div class="stat-card info">
      <div class="stat-icon">🔍</div>
      <div class="stat-num">${c['Review']}</div>
      <div class="stat-lbl">تحت المراجعة</div>
    </div>
    <div class="stat-card success">
      <div class="stat-icon">✅</div>
      <div class="stat-num">${c['Done']}</div>
      <div class="stat-lbl">مكتملة</div>
    </div>`;
}

// ─── جدول المشاريع ───────────────────────────────────────────
function renderProjectsTable(projects) {
  const tbody = document.getElementById('projects-table');
  if (!tbody) return;
  const user  = getCurrentUser();
  const users = getUsers();

  if (!projects.length) {
    tbody.innerHTML = `<tr><td colspan="5">
      <div class="empty-state">
        <div class="empty-icon">📭</div>
        <h3>لا توجد مشاريع</h3>
        <p>لم يتم العثور على مشاريع مطابقة للفلتر المحدد</p>
      </div>
    </td></tr>`;
    return;
  }

  tbody.innerHTML = projects.map(p => {
    const assignees = p.assigned_to.map(id => {
      const u = users.find(u => u.id === id);
      return u ? `<span style="display:inline-flex;align-items:center;gap:4px;font-size:12px"><span style="width:20px;height:20px;border-radius:50%;background:var(--primary-lt);color:var(--primary);display:inline-flex;align-items:center;justify-content:center;font-size:10px;font-weight:800">${u.name[0]}</span>${u.name}</span>` : '—';
    }).join(' ');

    const priorityColors = { high:'#f59e0b', urgent:'#ef4444', normal:'#94a3b8' };
    const priorityLabels = { high:'عالية', urgent:'عاجلة', normal:'عادية' };
    const priority = p.priority || 'normal';

    const isOverdue = p.deadline && new Date(p.deadline) < new Date() && p.status !== 'Done';
    const deadlineStr = p.deadline
      ? `<span style="font-size:11px;color:${isOverdue ? 'var(--danger)' : 'var(--muted)'}">${isOverdue ? '⚠️ ' : ''}${p.deadline}</span>`
      : '<span style="color:var(--muted);font-size:12px">—</span>';

    const canEdit = user.role !== ROLES.EMPLOYEE;

    return `<tr>
      <td>
        <div style="font-weight:700;margin-bottom:3px">${p.title}</div>
        <div style="font-size:12px;color:var(--muted);margin-bottom:4px">${p.description}</div>
        <span style="font-size:11px;font-weight:700;color:${priorityColors[priority]}">● ${priorityLabels[priority]}</span>
      </td>
      <td>
        <span class="badge ${STATUS_BADGE[p.status] || ''}">${STATUS_LABELS[p.status] || p.status}</span>
      </td>
      <td>${assignees || '<span style="color:var(--muted);font-size:13px">غير معيّن</span>'}</td>
      <td>
        <div style="font-size:13px;color:var(--muted)">${p.created_at}</div>
        ${deadlineStr}
      </td>
      <td>
        <div class="td-actions">
          <select onchange="updateProjectStatus(${p.id},this.value)"
                  style="width:128px;padding:6px 10px;font-size:13px;border-radius:var(--radius-sm)">
            ${STATUS_ORDER.map(s =>
              `<option value="${s}" ${p.status === s ? 'selected' : ''}>${STATUS_LABELS[s]}</option>`
            ).join('')}
          </select>
          <button class="btn btn-ghost btn-icon" title="تاريخ المشروع" onclick="showHistory(${p.id})">📜</button>
          ${canEdit ? `<button class="btn btn-ghost btn-icon" title="حذف" onclick="confirmDelete(${p.id})" style="color:var(--danger)">🗑</button>` : ''}
        </div>
      </td>
    </tr>`;
  }).join('');
}

// ─── تحديث حالة المشروع ─────────────────────────────────────
function updateProjectStatus(projectId, newStatus) {
  const projects = getProjects();
  const project  = projects.find(p => p.id === projectId);
  if (!project) return;
  const user = getCurrentUser();
  project.status = newStatus;
  if (!project.history) project.history = [];
  project.history.push({ status: newStatus, by: user.email, date: new Date().toISOString().split('T')[0] });
  saveProjects(projects);
  logAction('تغيير حالة المشروع إلى: ' + STATUS_LABELS[newStatus], projectId, user);
  toast('تم تغيير الحالة إلى: ' + STATUS_LABELS[newStatus], 'success');
  applyFilters();
  renderStats(getProjectsForUser(user));
}

// ─── إضافة مشروع ────────────────────────────────────────────
function addProject() {
  const title    = document.getElementById('new-title').value.trim();
  const desc     = document.getElementById('new-desc').value.trim();
  const assign   = parseInt(document.getElementById('new-assignee').value);
  const priority = document.getElementById('new-priority').value;
  const deadline = document.getElementById('new-deadline').value;

  if (!title) { toast('يرجى إدخال اسم المشروع', 'error'); return; }

  const projects = getProjects();
  const user     = getCurrentUser();
  const newId    = projects.length ? Math.max(...projects.map(p => p.id)) + 1 : 100;

  projects.push({
    id: newId, title, description: desc,
    assigned_to: assign ? [assign] : [],
    status: 'In Progress', priority,
    created_by: user.id,
    created_at: new Date().toISOString().split('T')[0],
    deadline: deadline || null,
    history: [{ status: 'Created', by: user.email, date: new Date().toISOString().split('T')[0] }]
  });

  saveProjects(projects);
  logAction('إضافة مشروع جديد: ' + title, newId, user);
  clearAddForm();
  toast('✅ تم إضافة المشروع بنجاح!', 'success');
  loadProjectsPage(user);
  updateProjectsBadge(user);
}

function clearAddForm() {
  ['new-title','new-desc','new-deadline'].forEach(id => { const el = document.getElementById(id); if(el) el.value=''; });
  const sel = document.getElementById('new-assignee'); if(sel) sel.selectedIndex=0;
}

// ─── حذف مشروع ───────────────────────────────────────────────
let pendingDeleteId = null;
function confirmDelete(projectId) {
  pendingDeleteId = projectId;
  document.getElementById('delete-modal').classList.add('open');
  document.getElementById('confirm-delete-btn').onclick = () => deleteProject(projectId);
}
function deleteProject(projectId) {
  const user     = getCurrentUser();
  const projects = getProjects().filter(p => p.id !== projectId);
  saveProjects(projects);
  logAction('حذف المشروع رقم: ' + projectId, projectId, user);
  document.getElementById('delete-modal').classList.remove('open');
  toast('تم حذف المشروع', 'info');
  loadProjectsPage(user);
  updateProjectsBadge(user);
}

// ─── موظفون ─────────────────────────────────────────────────
function populateAssigneeSelect() {
  const sel = document.getElementById('new-assignee');
  if (!sel) return;
  sel.innerHTML = `<option value="">— اختر موظف —</option>` +
    getUsers().filter(u => u.role === ROLES.EMPLOYEE)
              .map(e => `<option value="${e.id}">${e.name}</option>`).join('');
}

function loadEmployeesPage() {
  const tbody = document.getElementById('employees-table');
  if (!tbody) return;
  const users    = getUsers().filter(u => u.role !== ROLES.ADMIN);
  const projects = getProjects();

  tbody.innerHTML = users.map(u => {
    const active = projects.filter(p => p.assigned_to.includes(u.id) && p.status !== 'Done').length;
    const roleClass = { employee:'role-employee', manager:'role-manager', admin:'role-admin' }[u.role] || '';
    const roleLabel = { employee:'موظف', manager:'مدير', admin:'أدمن' }[u.role] || u.role;
    return `<tr>
      <td style="display:flex;align-items:center;gap:10px">
        <div style="width:36px;height:36px;border-radius:50%;background:var(--primary-lt);color:var(--primary);display:flex;align-items:center;justify-content:center;font-weight:800;font-size:14px">${u.name[0]}</div>
        <span style="font-weight:600">${u.name}</span>
      </td>
      <td><span class="role-badge ${roleClass}">${roleLabel}</span></td>
      <td style="color:var(--muted);font-size:13px">${u.email}</td>
      <td>
        <span style="font-weight:700;color:${active > 3 ? 'var(--danger)' : 'var(--text)'}">${active}</span>
        <span style="font-size:12px;color:var(--muted)"> مشروع</span>
      </td>
      <td style="color:var(--muted);font-size:13px">${u.personal_info?.phone || '—'}</td>
    </tr>`;
  }).join('');
}

// ═══════════════════════════════════════════════════════════════
//  المرحلة 7 — Kanban Board (Drag & Drop)
// ═══════════════════════════════════════════════════════════════
function loadKanbanPage(user) {
  const board = document.getElementById('kanban-board');
  if (!board) return;
  const projects = getProjectsForUser(user || getCurrentUser());
  const users    = getUsers();

  board.innerHTML = STATUS_ORDER.map(status => {
    const cards = projects.filter(p => p.status === status);
    return `
      <div class="kanban-col" data-status="${status}"
           ondragover="event.preventDefault();this.classList.add('drag-over')"
           ondragleave="this.classList.remove('drag-over')"
           ondrop="dropCard(event,this)">
        <div class="kanban-col-header">
          <span class="kanban-col-title">${STATUS_LABELS[status]}</span>
          <span class="kanban-count">${cards.length}</span>
        </div>
        ${cards.map(p => {
          const assignee = p.assigned_to.map(id => users.find(u => u.id === id)?.name || '').join(', ');
          const isOverdue = p.deadline && new Date(p.deadline) < new Date() && p.status !== 'Done';
          return `
            <div class="kanban-card" draggable="true" data-id="${p.id}"
                 ondragstart="dragStart(event,${p.id})"
                 ondragend="this.classList.remove('dragging')">
              <div class="kanban-card-title">${p.title}</div>
              <div class="kanban-card-desc">${p.description}</div>
              ${p.deadline ? `<div style="font-size:11px;color:${isOverdue?'var(--danger)':'var(--muted)'};margin-bottom:8px">${isOverdue?'⚠️ ':'📅 '}${p.deadline}</div>` : ''}
              <div class="kanban-card-meta">
                <div class="kanban-assignee">
                  <div class="kanban-avatar">${assignee ? assignee[0] : '?'}</div>
                  <span>${assignee || 'غير معيّن'}</span>
                </div>
                <button class="btn btn-ghost btn-icon btn-sm" onclick="showHistory(${p.id})">📜</button>
              </div>
            </div>`;
        }).join('')}
      </div>`;
  }).join('');
}

// ─── Drag & Drop ─────────────────────────────────────────────
let draggedId = null;
function dragStart(event, projectId) {
  draggedId = projectId;
  event.currentTarget.classList.add('dragging');
  event.dataTransfer.effectAllowed = 'move';
}

function dropCard(event, col) {
  event.preventDefault();
  col.classList.remove('drag-over');
  if (!draggedId) return;
  const newStatus = col.dataset.status;
  updateProjectStatus(draggedId, newStatus);
  draggedId = null;
  const user = getCurrentUser();
  loadKanbanPage(user);
}

// ═══════════════════════════════════════════════════════════════
//  تاريخ المشروع (Modal)
// ═══════════════════════════════════════════════════════════════
function showHistory(projectId) {
  const project = getProjects().find(p => p.id === projectId);
  if (!project) return;
  document.getElementById('modal-project-title').textContent = '📜 ' + project.title;
  const history = project.history || [];
  document.getElementById('modal-history-content').innerHTML = history.length
    ? `<div class="timeline">${[...history].reverse().map(h => `
        <div class="timeline-item">
          <div class="timeline-status"><span class="badge ${STATUS_BADGE[h.status]||'badge-neutral'}">${STATUS_LABELS[h.status]||h.status}</span></div>
          <div class="timeline-meta">بواسطة: ${h.by} — ${h.date}</div>
        </div>`).join('')}</div>`
    : `<p style="color:var(--muted);text-align:center;padding:24px">لا يوجد تاريخ</p>`;
  document.getElementById('history-modal').classList.add('open');
}

function closeHistoryModal() { document.getElementById('history-modal').classList.remove('open'); }
function closeModal(event)   { if (event.target.classList.contains('modal-overlay')) event.target.classList.remove('open'); }

// ═══════════════════════════════════════════════════════════════
//  الملف الشخصي
// ═══════════════════════════════════════════════════════════════
function loadProfilePage(user) {
  const f = id => document.getElementById(id);
  if (f('profile-name'))    f('profile-name').value    = user.name;
  if (f('profile-email'))   f('profile-email').value   = user.email;
  if (f('profile-phone'))   f('profile-phone').value   = user.personal_info?.phone   || '';
  if (f('profile-address')) f('profile-address').value = user.personal_info?.address || '';
}

function saveProfile() {
  const users  = getUsers();
  const cur    = getCurrentUser();
  const idx    = users.findIndex(u => u.id === cur.id);
  if (idx === -1) return;

  const name = document.getElementById('profile-name').value.trim();
  if (name) users[idx].name = name;
  users[idx].personal_info.phone   = document.getElementById('profile-phone').value.trim();
  users[idx].personal_info.address = document.getElementById('profile-address').value.trim();

  saveUsers(users);
  sessionStorage.setItem('currentUser', JSON.stringify(users[idx]));
  logAction('تعديل الملف الشخصي', null, users[idx]);
  toast('✅ تم حفظ التغييرات!', 'success');

  // تحديث sidebar
  document.getElementById('sidebar-name').textContent = users[idx].name;
}

function changePassword() {
  const oldPass     = document.getElementById('profile-old-pass').value;
  const newPass     = document.getElementById('profile-new-pass').value;
  const confirmPass = document.getElementById('profile-confirm-pass').value;
  const users       = getUsers();
  const cur         = getCurrentUser();
  const idx         = users.findIndex(u => u.id === cur.id);

  if (users[idx].password !== oldPass) { toast('كلمة المرور الحالية غير صحيحة', 'error'); return; }
  if (!newPass || newPass.length < 4)  { toast('كلمة المرور الجديدة قصيرة جداً', 'error'); return; }
  if (newPass !== confirmPass)          { toast('كلمة المرور غير متطابقة', 'error'); return; }

  users[idx].password = newPass;
  saveUsers(users);
  sessionStorage.setItem('currentUser', JSON.stringify(users[idx]));
  logAction('تغيير كلمة المرور', null, users[idx]);
  ['profile-old-pass','profile-new-pass','profile-confirm-pass'].forEach(id => { document.getElementById(id).value=''; });
  toast('✅ تم تغيير كلمة المرور', 'success');
}

// ═══════════════════════════════════════════════════════════════
//  السجلات
// ═══════════════════════════════════════════════════════════════
function loadLogsPage() { renderLogsTable(); }

function renderLogsTable() {
  const tbody  = document.getElementById('logs-table');
  if (!tbody) return;
  const search = (document.getElementById('logs-search')?.value || '').toLowerCase();
  const users  = getUsers();
  let   logs   = getLogs();

  if (search) logs = logs.filter(l => {
    const u = users.find(u => u.id === l.user_id);
    return (u?.name || '').toLowerCase().includes(search) || l.action.toLowerCase().includes(search);
  });

  if (!logs.length) {
    tbody.innerHTML = `<tr><td colspan="4" style="text-align:center;color:var(--muted);padding:32px">لا توجد سجلات</td></tr>`;
    return;
  }

  tbody.innerHTML = [...logs].reverse().map(l => {
    const u = users.find(u => u.id === l.user_id);
    return `<tr>
      <td style="font-weight:600">${u ? u.name : 'مجهول'}</td>
      <td>${l.action}</td>
      <td style="color:var(--muted);font-size:13px">${l.project_id || '—'}</td>
      <td style="font-size:12px;color:var(--muted)">${new Date(l.timestamp).toLocaleString('ar-LY')}</td>
    </tr>`;
  }).join('');
}

function clearLogs() {
  if (!confirm('هل أنت متأكد من مسح جميع السجلات؟')) return;
  localStorage.setItem('logs', '[]');
  renderLogsTable();
  toast('تم مسح السجلات', 'info');
}

// ═══════════════════════════════════════════════════════════════
//  المرحلة 7 — تسجيل النشاطات
// ═══════════════════════════════════════════════════════════════
function logAction(action, projectId, user) {
  const u = user || getCurrentUser();
  if (!u) return;
  const logs = getLogs();
  logs.push({ user_id: u.id, action, project_id: projectId, timestamp: new Date().toISOString() });
  localStorage.setItem('logs', JSON.stringify(logs));
}

// ═══════════════════════════════════════════════════════════════
//  المرحلة 7 — تصدير البيانات
// ═══════════════════════════════════════════════════════════════
function downloadCSV(content, filename) {
  const BOM  = '\uFEFF'; // دعم العربية في Excel
  const blob = new Blob([BOM + content], { type: 'text/csv;charset=utf-8;' });
  const url  = URL.createObjectURL(blob);
  const a    = Object.assign(document.createElement('a'), { href: url, download: filename });
  document.body.appendChild(a); a.click(); document.body.removeChild(a);
  URL.revokeObjectURL(url);
}

function exportCSV() {
  const users    = getUsers();
  const projects = getProjects();
  const header   = ['رقم المشروع','الاسم','الوصف','الحالة','الأولوية','المسؤولون','تاريخ الإنشاء','تاريخ التسليم'];
  const rows = projects.map(p => {
    const names = p.assigned_to.map(id => users.find(u=>u.id===id)?.name || '').join(' - ');
    return [p.id, p.title, p.description, STATUS_LABELS[p.status]||p.status, p.priority||'عادية', names, p.created_at, p.deadline||'—'];
  });
  const csv = [header, ...rows].map(r => r.map(c => `"${String(c).replace(/"/g,'""')}"`).join(',')).join('\n');
  downloadCSV(csv, `projects_${new Date().toISOString().split('T')[0]}.csv`);
  toast('✅ تم تصدير المشاريع', 'success');
}

function exportUsersCSV() {
  const users  = getUsers();
  const projects = getProjects();
  const header = ['الاسم','الدور','البريد','الهاتف','العنوان','عدد المشاريع النشطة'];
  const rows = users.map(u => {
    const active = projects.filter(p => p.assigned_to.includes(u.id) && p.status !== 'Done').length;
    const roleLabel = { employee:'موظف', manager:'مدير', admin:'مبرمج أعلى' }[u.role] || u.role;
    return [u.name, roleLabel, u.email, u.personal_info?.phone||'', u.personal_info?.address||'', active];
  });
  const csv = [header, ...rows].map(r => r.map(c => `"${String(c).replace(/"/g,'""')}"`).join(',')).join('\n');
  downloadCSV(csv, `users_${new Date().toISOString().split('T')[0]}.csv`);
  toast('✅ تم تصدير الموظفين', 'success');
}

function exportLogsCSV() {
  const users  = getUsers();
  const logs   = getLogs();
  const header = ['المستخدم','الإجراء','رقم المشروع','التاريخ والوقت'];
  const rows = logs.map(l => {
    const u = users.find(u => u.id === l.user_id);
    return [u?.name||'مجهول', l.action, l.project_id||'—', new Date(l.timestamp).toLocaleString('ar-LY')];
  });
  const csv = [header, ...rows].map(r => r.map(c => `"${String(c).replace(/"/g,'""')}"`).join(',')).join('\n');
  downloadCSV(csv, `logs_${new Date().toISOString().split('T')[0]}.csv`);
  toast('✅ تم تصدير السجلات', 'success');
}

function exportFullBackup() {
  const backup = {
    exported_at: new Date().toISOString(),
    users:    getUsers(),
    projects: getProjects(),
    logs:     getLogs()
  };
  const blob = new Blob([JSON.stringify(backup, null, 2)], { type: 'application/json' });
  const url  = URL.createObjectURL(blob);
  const a    = Object.assign(document.createElement('a'), { href: url, download: `backup_${new Date().toISOString().split('T')[0]}.json` });
  document.body.appendChild(a); a.click(); document.body.removeChild(a);
  URL.revokeObjectURL(url);
  toast('✅ تم تصدير النسخة الاحتياطية', 'success');
}

// ═══════════════════════════════════════════════════════════════
//  Toast Notifications
// ═══════════════════════════════════════════════════════════════
function toast(msg, type = 'info') {
  const icons = { success:'✅', error:'❌', info:'ℹ️' };
  const container = document.getElementById('toast-container');
  if (!container) return;
  const el = document.createElement('div');
  el.className = `toast toast-${type}`;
  el.innerHTML = `<span class="toast-icon">${icons[type]||'ℹ️'}</span><span style="flex:1">${msg}</span><button class="toast-close" onclick="this.parentElement.remove()">✕</button>`;
  container.appendChild(el);
  setTimeout(() => {
    el.style.animation = 'slideOut .3s ease forwards';
    setTimeout(() => el.remove(), 300);
  }, 3500);
}

// ═══════════════════════════════════════════════════════════════
//  Helpers
// ═══════════════════════════════════════════════════════════════
const getUsers    = () => JSON.parse(localStorage.getItem('users'))    || [];
const getProjects = () => JSON.parse(localStorage.getItem('projects')) || [];
const getLogs     = () => JSON.parse(localStorage.getItem('logs'))     || [];
const saveUsers   = d  => localStorage.setItem('users',    JSON.stringify(d));
const saveProjects= d  => localStorage.setItem('projects', JSON.stringify(d));

// ─── Bootstrap ───────────────────────────────────────────────
document.addEventListener('DOMContentLoaded', () => {
  if (window.location.pathname.endsWith('dashboard.html')) initDashboard();
});

FILEEOF_JS_APP_JS
echo "✅ js/app.js جاهز"

echo ""
echo "════════════════════════════════════════"
echo "✅ اكتمل إنشاء المشروع بالكامل!"
echo "════════════════════════════════════════"
echo ""
find . -type f | sort | while read f; do printf "  %s\n" "$f"; done
echo ""
echo "📌 للتشغيل:"
echo "   cd project-manager"
echo "   python3 -m http.server 8080"
echo "   ثم افتح: http://localhost:8080"
echo ""
echo "🔑 بيانات الدخول:"
echo "   موظف      ali@example.com      / 1234"
echo "   مدير      sara@example.com     / 1234"
echo "   أدمن      admin@example.com    / admin123"