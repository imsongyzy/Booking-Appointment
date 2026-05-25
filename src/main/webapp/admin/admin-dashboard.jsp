<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Dashboard | Hospital HMS</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
<style>
  body { background: #f0f2f5; margin: 0; padding: 0; }
  .sidebar {
    background: linear-gradient(135deg, #1e3c72 0%, #2a5298 100%);
    min-height: 100vh;
    position: fixed;
    left: 0;
    top: 0;
    width: 250px;
  }
  .main-content {
    margin-left: 250px;
    padding: 20px;
  }
  .sidebar .nav-link {
    color: rgba(255,255,255,0.8);
    padding: 12px 20px;
    margin: 5px 0;
    border-radius: 10px;
    transition: all 0.3s;
    cursor: pointer;
    display: block;
    text-decoration: none;
  }
  .sidebar .nav-link:hover {
    background: rgba(255,255,255,0.1);
    color: white;
  }
  .sidebar .nav-link i { margin-right: 10px; width: 25px; }
  .logout-btn {
    background: rgba(255,255,255,0.1);
    border: none;
    color: white;
    padding: 10px 20px;
    border-radius: 10px;
    width: 100%;
    cursor: pointer;
  }
  .logout-btn:hover { background: rgba(255,255,255,0.2); }
  .content-section { display: none; }
  .content-section.active { display: block; }
  .card { border-radius: 10px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
</style>
</head>
<body>

<!-- Sidebar -->
<div class="sidebar p-3">
  <div class="text-center text-white mb-4">
    <i class="fas fa-hospital-user fa-3x mb-2"></i>
    <h4>MediLab</h4>
    <p class="small">Admin Portal</p>
  </div>
  <hr class="text-white">
  <nav class="nav flex-column">
    <a class="nav-link" onclick="showSection('dashboard')">
      <i class="fas fa-tachometer-alt"></i> Dashboard
    </a>
    <a class="nav-link" href="${pageContext.request.contextPath}/admin/doctor?action=list">
      <i class="fas fa-user-md"></i> Doctors
    </a>
    <a class="nav-link" onclick="showSection('patients')">
      <i class="fas fa-users"></i> Patients
    </a>
    <a class="nav-link" onclick="showSection('appointments')">
      <i class="fas fa-calendar-check"></i> Appointments
    </a>
    <a class="nav-link" onclick="showSection('departments')">
      <i class="fas fa-building"></i> Departments
    </a>
  </nav>
  <hr class="text-white">
  <div class="mt-auto">
    <form action="${pageContext.request.contextPath}/admin/login" method="get">
      <input type="hidden" name="mode" value="LOGOUT">
      <button type="submit" class="logout-btn">
        <i class="fas fa-sign-out-alt me-2"></i> Logout
      </button>
    </form>
  </div>
</div>

<!-- Main Content -->
<div class="main-content">
  
  <!-- Dashboard Section -->
  <div id="dashboardSection" class="content-section active">
    <div class="d-flex justify-content-between align-items-center mb-4">
      <h2><i class="fas fa-tachometer-alt me-2"></i> Admin Dashboard</h2>
      <div class="text-muted">Welcome, ${sessionScope.adminUser.name}</div>
    </div>
    <div class="card">
      <div class="card-body text-center py-5">
        <i class="fas fa-check-circle fa-4x text-success mb-3"></i>
        <h4>Welcome to Admin Panel!</h4>
        <p class="text-muted">Select an option from the sidebar to manage.</p>
      </div>
    </div>
  </div>

  <!-- Patients Section -->
  <div id="patientsSection" class="content-section">
    <h2><i class="fas fa-users me-2"></i> Manage Patients</h2>
    <div class="card mt-3">
      <div class="card-body">
        <p class="text-muted">Patient management coming soon...</p>
      </div>
    </div>
  </div>

  <!-- Appointments Section -->
  <div id="appointmentsSection" class="content-section">
    <h2><i class="fas fa-calendar-check me-2"></i> Manage Appointments</h2>
    <div class="card mt-3">
      <div class="card-body">
        <p class="text-muted">Appointment management coming soon...</p>
      </div>
    </div>
  </div>

  <!-- Departments Section -->
  <div id="departmentsSection" class="content-section">
    <h2><i class="fas fa-building me-2"></i> Manage Departments</h2>
    <div class="card mt-3">
      <div class="card-body">
        <p class="text-muted">Department management coming soon...</p>
      </div>
    </div>
  </div>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script>
  function showSection(section) {
    document.querySelectorAll('.content-section').forEach(el => {
      el.classList.remove('active');
    });
    document.getElementById(section + 'Section').classList.add('active');
  }
</script>
</body>
</html>