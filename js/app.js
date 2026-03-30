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
