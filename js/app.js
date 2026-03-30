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

