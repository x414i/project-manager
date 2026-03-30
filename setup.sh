#!/bin/bash
# ============================================================
#  setup.sh — Project Manager
#  شغّله في أي مجلد تريد، يبني المشروع كاملاً بجانبه
# ============================================================
set -e

echo "🚀 إنشاء هيكل مشروع Project Manager..."

mkdir -p project-manager/{css,js,data}
cd project-manager

# ─── data/users.json ─────────────────────────────────────────
cat > data/users.json << 'JSON'
[
  {
    "id": 1,
    "name": "علي المبروك",
    "role": "employee",
    "email": "ali@example.com",
    "password": "1234",
    "personal_info": { "phone": "00218911000001", "address": "مصراتة، ليبيا" }
  },
  {
    "id": 2,
    "name": "سارة القذافي",
    "role": "manager",
    "email": "sara@example.com",
    "password": "1234",
    "personal_info": { "phone": "00218912000002", "address": "طرابلس، ليبيا" }
  },
  {
    "id": 3,
    "name": "Admin",
    "role": "admin",
    "email": "admin@example.com",
    "password": "admin123",
    "personal_info": { "phone": "", "address": "" }
  }
]
JSON

# ─── data/projects.json ──────────────────────────────────────
cat > data/projects.json << 'JSON'
[
  {
    "id": 101,
    "title": "تصميم موقع الشركة",
    "description": "إعادة تصميم الموقع الرسمي بواجهة حديثة",
    "assigned_to": [1],
    "status": "In Progress",
    "created_by": 2,
    "created_at": "2026-03-30",
    "history": [
      { "status": "Created",     "by": "sara@example.com", "date": "2026-03-30" },
      { "status": "In Progress", "by": "ali@example.com",  "date": "2026-03-31" }
    ]
  }
]
JSON

# ─── data/logs.json ──────────────────────────────────────────
echo "[]" > data/logs.json

echo "✅ ملفات JSON جاهزة"

# ─── css/style.css ───────────────────────────────────────────
cat > css/style.css << 'CSS'
*, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }

:root {
  --primary:    #4f46e5;
  --primary-dk: #3730a3;
  --bg:         #f8fafc;
  --surface:    #ffffff;
  --border:     #e2e8f0;
  --text:       #1e293b;
  --muted:      #64748b;
  --danger:     #ef4444;
  --success:    #22c55e;
  --warning:    #f59e0b;
  --radius: 10px;
  --shadow: 0 2px 12px rgba(0,0,0,.08);
}

body { font-family: 'Segoe UI', Tahoma, sans-serif; background: var(--bg); color: var(--text); direction: rtl; }

.btn { display:inline-flex;align-items:center;gap:6px;padding:8px 18px;border-radius:var(--radius);border:none;cursor:pointer;font-size:14px;font-weight:600;transition:all .2s; }
.btn-primary { background:var(--primary);color:#fff; }
.btn-primary:hover { background:var(--primary-dk); }
.btn-outline { background:transparent;border:1.5px solid var(--border);color:var(--text); }
.btn-outline:hover { border-color:var(--primary);color:var(--primary); }

input, select, textarea { width:100%;padding:10px 14px;border:1.5px solid var(--border);border-radius:var(--radius);font-size:14px;background:var(--surface);color:var(--text);transition:border .2s;outline:none; }
input:focus, select:focus { border-color:var(--primary); }
label { display:block;font-size:13px;font-weight:600;color:var(--muted);margin-bottom:6px; }

.badge { display:inline-block;padding:3px 10px;border-radius:20px;font-size:12px;font-weight:600; }
.badge-progress { background:#fef3c7;color:#92400e; }
.badge-review   { background:#dbeafe;color:#1e40af; }
.badge-done     { background:#dcfce7;color:#166534; }
.badge-blocked  { background:#fee2e2;color:#991b1b; }
CSS

echo "✅ ملف CSS جاهز"

# ─── index.html ──────────────────────────────────────────────
cat > index.html << 'HTML'
<!DOCTYPE html>
<html lang="ar" dir="rtl">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>تسجيل الدخول — Project Manager</title>
  <link rel="stylesheet" href="css/style.css">
  <style>
    body{display:flex;align-items:center;justify-content:center;min-height:100vh}
    .login-card{background:var(--surface);padding:40px;border-radius:16px;box-shadow:var(--shadow);width:100%;max-width:400px;border:1px solid var(--border)}
    .login-card h1{font-size:22px;margin-bottom:6px}
    .login-card p{color:var(--muted);font-size:14px;margin-bottom:28px}
    .form-group{margin-bottom:18px}
    .error-msg{color:var(--danger);font-size:13px;margin-top:12px;display:none}
  </style>
</head>
<body>
  <div class="login-card">
    <h1>مرحباً 👋</h1>
    <p>سجّل دخولك للوصول للوحة التحكم</p>
    <div class="form-group">
      <label for="email">البريد الإلكتروني</label>
      <input type="email" id="email" placeholder="example@email.com">
    </div>
    <div class="form-group">
      <label for="password">كلمة المرور</label>
      <input type="password" id="password" placeholder="••••••••">
    </div>
    <button class="btn btn-primary" style="width:100%" onclick="handleLogin()">دخول</button>
    <p class="error-msg" id="error-msg"></p>
  </div>
  <script src="js/app.js"></script>
</body>
</html>
HTML

# ─── dashboard.html ──────────────────────────────────────────
cat > dashboard.html << 'HTML'
<!DOCTYPE html>
<html lang="ar" dir="rtl">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>لوحة التحكم — Project Manager</title>
  <link rel="stylesheet" href="css/style.css">
  <style>
    body{display:flex;min-height:100vh}
    .sidebar{width:240px;background:var(--surface);border-left:1px solid var(--border);padding:24px 16px;display:flex;flex-direction:column;gap:8px;position:fixed;height:100vh;right:0}
    .sidebar .logo{font-size:18px;font-weight:700;padding:8px 12px;margin-bottom:16px;color:var(--primary)}
    .sidebar .nav-item{padding:10px 14px;border-radius:var(--radius);cursor:pointer;font-size:14px;font-weight:500;color:var(--muted);transition:all .2s}
    .sidebar .nav-item:hover,.sidebar .nav-item.active{background:#ede9fe;color:var(--primary)}
    .sidebar .user-info{margin-top:auto;padding:12px;background:var(--bg);border-radius:var(--radius);font-size:13px}
    .sidebar .user-info strong{display:block;color:var(--text)}
    .sidebar .user-info span{color:var(--muted)}
    .main{margin-right:240px;padding:32px;flex:1}
    .page{display:none}
    .page.active{display:block}
    .page-title{font-size:22px;font-weight:700;margin-bottom:24px}
    .stats-grid{display:grid;grid-template-columns:repeat(auto-fit,minmax(160px,1fr));gap:16px;margin-bottom:28px}
    .stat-card{background:var(--surface);border:1px solid var(--border);border-radius:var(--radius);padding:18px}
    .stat-card .num{font-size:28px;font-weight:700;color:var(--primary)}
    .stat-card .lbl{font-size:13px;color:var(--muted);margin-top:4px}
    .table-wrap{background:var(--surface);border:1px solid var(--border);border-radius:var(--radius);overflow:hidden}
    table{width:100%;border-collapse:collapse;font-size:14px}
    th{background:var(--bg);padding:12px 16px;text-align:right;font-weight:600;color:var(--muted);font-size:12px;border-bottom:1px solid var(--border)}
    td{padding:14px 16px;border-bottom:1px solid var(--border)}
    tr:last-child td{border-bottom:none}
    tr:hover td{background:#f8faff}
  </style>
</head>
<body>
  <aside class="sidebar">
    <div class="logo">📋 Project Manager</div>
    <div class="nav-item active" onclick="showPage('projects',event)">🗂 المشاريع</div>
    <div class="nav-item" id="nav-add-project" style="display:none" onclick="showPage('add-project',event)">➕ إضافة مشروع</div>
    <div class="nav-item" id="nav-logs" style="display:none" onclick="showPage('logs',event)">📜 السجلات</div>
    <div class="nav-item" onclick="showPage('profile',event)">👤 الملف الشخصي</div>
    <div class="user-info">
      <strong id="sidebar-name">—</strong>
      <span id="sidebar-role">—</span><br><br>
      <button class="btn btn-outline" style="width:100%;font-size:12px" onclick="logout()">تسجيل خروج</button>
    </div>
  </aside>

  <main class="main">
    <div class="page active" id="page-projects">
      <div class="page-title">المشاريع</div>
      <div class="stats-grid" id="stats-grid"></div>
      <div class="table-wrap">
        <table>
          <thead><tr><th>المشروع</th><th>الحالة</th><th>تاريخ الإنشاء</th><th>تغيير الحالة</th></tr></thead>
          <tbody id="projects-table"></tbody>
        </table>
      </div>
    </div>

    <div class="page" id="page-add-project">
      <div class="page-title">إضافة مشروع جديد</div>
      <div style="max-width:500px;background:var(--surface);padding:28px;border-radius:var(--radius);border:1px solid var(--border)">
        <div style="margin-bottom:18px"><label>اسم المشروع</label><input type="text" id="new-title" placeholder="عنوان المشروع"></div>
        <div style="margin-bottom:18px"><label>الوصف</label><textarea id="new-desc" rows="3" placeholder="وصف مختصر"></textarea></div>
        <div style="margin-bottom:24px"><label>تعيين لموظف</label><select id="new-assignee"></select></div>
        <button class="btn btn-primary" onclick="addProject()">💾 حفظ المشروع</button>
      </div>
    </div>

    <div class="page" id="page-logs">
      <div class="page-title">سجل النشاطات</div>
      <div class="table-wrap">
        <table>
          <thead><tr><th>المستخدم</th><th>الإجراء</th><th>المشروع</th><th>الوقت</th></tr></thead>
          <tbody id="logs-table"></tbody>
        </table>
      </div>
    </div>

    <div class="page" id="page-profile">
      <div class="page-title">الملف الشخصي</div>
      <div style="max-width:480px;background:var(--surface);padding:28px;border-radius:var(--radius);border:1px solid var(--border)">
        <div style="margin-bottom:18px"><label>الاسم</label><input type="text" id="profile-name"></div>
        <div style="margin-bottom:18px"><label>الهاتف</label><input type="text" id="profile-phone"></div>
        <div style="margin-bottom:18px"><label>العنوان</label><input type="text" id="profile-address"></div>
        <div style="margin-bottom:18px"><label>كلمة مرور جديدة (اتركها فارغة للإبقاء)</label><input type="password" id="profile-pass"></div>
        <button class="btn btn-primary" onclick="saveProfile()">💾 حفظ التغييرات</button>
      </div>
    </div>
  </main>

  <script src="js/app.js"></script>
</body>
</html>
HTML

echo "✅ ملفات HTML جاهزة"

# ─── js/app.js ───────────────────────────────────────────────
cat > js/app.js << 'JS'
/* ============================================================
   app.js — Project Manager
   المرحلة 3: Auth + Session + Role Routing
   المرحلة 4+5: Projects, Logs, Profile
   ============================================================ */

const ROLES = { EMPLOYEE:"employee", MANAGER:"manager", ADMIN:"admin" };

const STATUS_LABELS = { "In Progress":"قيد التنفيذ","Review":"مراجعة","Done":"مكتمل","Blocked":"محظور" };
const STATUS_BADGE  = { "In Progress":"badge-progress","Review":"badge-review","Done":"badge-done","Blocked":"badge-blocked" };

// ─── تهيئة LocalStorage ──────────────────────────────────────
function initStorage() {
  if (!localStorage.getItem("users")) {
    localStorage.setItem("users", JSON.stringify([
      { id:1, name:"علي المبروك",   role:"employee", email:"ali@example.com",   password:"1234",     personal_info:{ phone:"00218911000001", address:"مصراتة، ليبيا" } },
      { id:2, name:"سارة القذافي", role:"manager",  email:"sara@example.com",  password:"1234",     personal_info:{ phone:"00218912000002", address:"طرابلس، ليبيا" } },
      { id:3, name:"Admin",          role:"admin",    email:"admin@example.com", password:"admin123", personal_info:{ phone:"", address:"" } }
    ]));
  }
  if (!localStorage.getItem("projects")) {
    localStorage.setItem("projects", JSON.stringify([
      { id:101, title:"تصميم موقع الشركة", description:"إعادة تصميم الموقع الرسمي", assigned_to:[1],
        status:"In Progress", created_by:2, created_at:"2026-03-30",
        history:[{ status:"Created", by:"sara@example.com", date:"2026-03-30" }] }
    ]));
  }
  if (!localStorage.getItem("logs")) localStorage.setItem("logs","[]");
}

// ══════════════════════════════════════════════════════════════
//  المرحلة 3 — Auth
// ══════════════════════════════════════════════════════════════
function handleLogin() {
  const email = document.getElementById("email").value.trim();
  const pass  = document.getElementById("password").value.trim();
  if (!email || !pass) { showError("يرجى إدخال البريد وكلمة المرور"); return; }
  initStorage();
  const user = getUsers().find(u => u.email === email && u.password === pass);
  if (!user) { showError("❌ البريد أو كلمة المرور غير صحيحة"); return; }
  sessionStorage.setItem("currentUser", JSON.stringify(user));
  logAction("تسجيل دخول", null, user);
  window.location.href = "dashboard.html";
}
function showError(msg) {
  const el = document.getElementById("error-msg");
  if (el) { el.textContent = msg; el.style.display = "block"; }
}
function logout() { sessionStorage.removeItem("currentUser"); window.location.href = "index.html"; }
function getCurrentUser() { const r = sessionStorage.getItem("currentUser"); return r ? JSON.parse(r) : null; }
function requireAuth() { const u = getCurrentUser(); if (!u) { window.location.href="index.html"; return null; } return u; }

// ══════════════════════════════════════════════════════════════
//  Dashboard Init
// ══════════════════════════════════════════════════════════════
function initDashboard() {
  initStorage();
  const user = requireAuth(); if (!user) return;
  document.getElementById("sidebar-name").textContent = user.name;
  document.getElementById("sidebar-role").textContent = { employee:"موظف",manager:"مدير",admin:"مبرمج أعلى" }[user.role] || user.role;
  if (user.role===ROLES.MANAGER || user.role===ROLES.ADMIN) document.getElementById("nav-add-project").style.display="block";
  if (user.role===ROLES.ADMIN) document.getElementById("nav-logs").style.display="block";
  loadProjectsPage(user);
  loadProfilePage(user);
  loadLogsPage();
  populateAssigneeSelect();
}

function showPage(name, e) {
  document.querySelectorAll(".page").forEach(p => p.classList.remove("active"));
  document.querySelectorAll(".nav-item").forEach(n => n.classList.remove("active"));
  document.getElementById("page-"+name).classList.add("active");
  if (e) e.currentTarget.classList.add("active");
}

// ══════════════════════════════════════════════════════════════
//  المشاريع
// ══════════════════════════════════════════════════════════════
function loadProjectsPage(user) {
  const projects = getProjectsForUser(user);
  renderStats(projects);
  renderProjectsTable(projects);
}
function getProjectsForUser(user) {
  const all = getProjects();
  return user.role===ROLES.EMPLOYEE ? all.filter(p=>p.assigned_to.includes(user.id)) : all;
}
function renderStats(projects) {
  const grid = document.getElementById("stats-grid"); if (!grid) return;
  const c = { "In Progress":0,"Review":0,"Done":0,"Blocked":0 };
  projects.forEach(p => { if (c[p.status]!==undefined) c[p.status]++; });
  grid.innerHTML = `
    <div class="stat-card"><div class="num">${projects.length}</div><div class="lbl">إجمالي المشاريع</div></div>
    <div class="stat-card"><div class="num" style="color:var(--warning)">${c["In Progress"]}</div><div class="lbl">قيد التنفيذ</div></div>
    <div class="stat-card"><div class="num" style="color:#3b82f6">${c["Review"]}</div><div class="lbl">مراجعة</div></div>
    <div class="stat-card"><div class="num" style="color:var(--success)">${c["Done"]}</div><div class="lbl">مكتملة</div></div>`;
}
function renderProjectsTable(projects) {
  const tbody = document.getElementById("projects-table"); if (!tbody) return;
  if (!projects.length) { tbody.innerHTML=`<tr><td colspan="4" style="text-align:center;color:var(--muted);padding:32px">لا توجد مشاريع</td></tr>`; return; }
  tbody.innerHTML = projects.map(p=>`
    <tr>
      <td><strong>${p.title}</strong><div style="font-size:12px;color:var(--muted);margin-top:3px">${p.description}</div></td>
      <td><span class="badge ${STATUS_BADGE[p.status]||''}">${STATUS_LABELS[p.status]||p.status}</span></td>
      <td style="color:var(--muted);font-size:13px">${p.created_at}</td>
      <td><select onchange="updateProjectStatus(${p.id},this.value)" style="width:130px;padding:6px 10px;font-size:13px">
        ${Object.keys(STATUS_LABELS).map(s=>`<option value="${s}" ${p.status===s?"selected":""}>${STATUS_LABELS[s]}</option>`).join("")}
      </select></td>
    </tr>`).join("");
}
function updateProjectStatus(projectId, newStatus) {
  const projects = getProjects();
  const project  = projects.find(p=>p.id===projectId); if (!project) return;
  const user = getCurrentUser();
  project.status = newStatus;
  project.history.push({ status:newStatus, by:user.email, date:new Date().toISOString().split("T")[0] });
  saveProjects(projects);
  logAction("تغيير الحالة إلى: "+STATUS_LABELS[newStatus], projectId, user);
  loadProjectsPage(user);
}
function addProject() {
  const title  = document.getElementById("new-title").value.trim();
  const desc   = document.getElementById("new-desc").value.trim();
  const assign = parseInt(document.getElementById("new-assignee").value);
  if (!title) { alert("يرجى إدخال اسم المشروع"); return; }
  const projects=getProjects(), user=getCurrentUser();
  const newId = projects.length ? Math.max(...projects.map(p=>p.id))+1 : 100;
  projects.push({ id:newId, title, description:desc, assigned_to:assign?[assign]:[], status:"In Progress",
    created_by:user.id, created_at:new Date().toISOString().split("T")[0],
    history:[{ status:"Created", by:user.email, date:new Date().toISOString().split("T")[0] }] });
  saveProjects(projects);
  logAction("إضافة مشروع جديد", newId, user);
  document.getElementById("new-title").value = document.getElementById("new-desc").value = "";
  alert("✅ تم إضافة المشروع!");
  loadProjectsPage(user);
}
function populateAssigneeSelect() {
  const sel=document.getElementById("new-assignee"); if (!sel) return;
  sel.innerHTML = `<option value="">— اختر موظف —</option>` +
    getUsers().filter(u=>u.role===ROLES.EMPLOYEE).map(e=>`<option value="${e.id}">${e.name}</option>`).join("");
}

// ══════════════════════════════════════════════════════════════
//  الملف الشخصي
// ══════════════════════════════════════════════════════════════
function loadProfilePage(user) {
  const f=id=>document.getElementById(id);
  if(f("profile-name"))    f("profile-name").value    = user.name;
  if(f("profile-phone"))   f("profile-phone").value   = user.personal_info?.phone   || "";
  if(f("profile-address")) f("profile-address").value = user.personal_info?.address || "";
}
function saveProfile() {
  const users=getUsers(), cur=getCurrentUser(), idx=users.findIndex(u=>u.id===cur.id); if(idx===-1) return;
  const name=document.getElementById("profile-name").value.trim();
  if(name) users[idx].name=name;
  users[idx].personal_info.phone   = document.getElementById("profile-phone").value.trim();
  users[idx].personal_info.address = document.getElementById("profile-address").value.trim();
  const pass=document.getElementById("profile-pass").value.trim();
  if(pass) users[idx].password=pass;
  saveUsers(users);
  sessionStorage.setItem("currentUser", JSON.stringify(users[idx]));
  logAction("تعديل الملف الشخصي", null, users[idx]);
  alert("✅ تم حفظ التغييرات!");
}

// ══════════════════════════════════════════════════════════════
//  السجلات
// ══════════════════════════════════════════════════════════════
function loadLogsPage() {
  const tbody=document.getElementById("logs-table"); if(!tbody) return;
  const logs=getLogs(), users=getUsers();
  if(!logs.length){ tbody.innerHTML=`<tr><td colspan="4" style="text-align:center;color:var(--muted);padding:24px">لا توجد سجلات</td></tr>`; return; }
  tbody.innerHTML=[...logs].reverse().map(l=>{
    const u=users.find(u=>u.id===l.user_id);
    return `<tr><td>${u?u.name:"مجهول"}</td><td>${l.action}</td><td>${l.project_id||"—"}</td><td style="font-size:12px;color:var(--muted)">${new Date(l.timestamp).toLocaleString("ar-LY")}</td></tr>`;
  }).join("");
}

// ══════════════════════════════════════════════════════════════
//  تسجيل النشاطات
// ══════════════════════════════════════════════════════════════
function logAction(action, projectId, user) {
  const u=user||getCurrentUser(); if(!u) return;
  const logs=getLogs();
  logs.push({ user_id:u.id, action, project_id:projectId, timestamp:new Date().toISOString() });
  localStorage.setItem("logs", JSON.stringify(logs));
}

// ─── Helpers ─────────────────────────────────────────────────
const getUsers    = () => JSON.parse(localStorage.getItem("users"))    || [];
const getProjects = () => JSON.parse(localStorage.getItem("projects")) || [];
const getLogs     = () => JSON.parse(localStorage.getItem("logs"))     || [];
const saveUsers   = d  => localStorage.setItem("users",    JSON.stringify(d));
const saveProjects= d  => localStorage.setItem("projects", JSON.stringify(d));

// ─── Bootstrap ───────────────────────────────────────────────
document.addEventListener("DOMContentLoaded", () => {
  if (window.location.pathname.endsWith("dashboard.html")) initDashboard();
});
JS

echo "✅ js/app.js جاهز"
echo ""
echo "════════════════════════════════════"
echo "✅ اكتمل إنشاء هيكل المشروع!"
echo "════════════════════════════════════"
echo ""
echo "📁 الهيكل:"
find . -not -path './.git/*' -type f | sort
echo ""
echo "📌 للتشغيل:"
echo "   cd project-manager"
echo "   npx serve .          (Node)"
echo "   python3 -m http.server 8080  (Python)"
