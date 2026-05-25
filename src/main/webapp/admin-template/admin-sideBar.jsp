<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<style>
  * {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
  }
  
  /* Admin Container - Flexbox သုံးမယ် */
  .admin-container {
    display: flex;
    min-height: 100vh;
  }
  
  /* Sidebar - Fixed width */
  .admin-sidebar {
    width: 280px;
    background: linear-gradient(135deg, #1e3c72 0%, #2a5298 100%);
    flex-shrink: 0;  /* အကျုံ့မဝင်အောင် */
    position: sticky;
    top: 0;
    height: 100vh;
    overflow-y: auto;
  }
  
  /* Main Content - ကျန်တဲ့နေရာ အကုန်ယူမယ် */
  .admin-main-content {
    flex: 1;  /* ကျန်တာကို အကုန်ယူမယ် */
    padding: 20px;
    background: #f0f2f5;
    overflow-x: auto;  /* လိုမယ်ဆိုရင် scroll ထွက်မယ် */
  }
  
  .admin-sidebar .nav-link {
    color: rgba(255,255,255,0.8);
    padding: 12px 20px;
    margin: 5px 0;
    border-radius: 10px;
    transition: all 0.3s;
    display: block;
    text-decoration: none;
  }
  
  .admin-sidebar .nav-link:hover {
    background: rgba(255,255,255,0.1);
    color: white;
  }
  
  .admin-sidebar .nav-link i {
    margin-right: 10px;
    width: 25px;
  }
  
  .logout-btn {
    background: rgba(255,255,255,0.1);
    border: none;
    color: white;
    padding: 10px 20px;
    border-radius: 10px;
    width: 100%;
    cursor: pointer;
  }
  
  .logout-btn:hover {
    background: rgba(255,255,255,0.2);
  }
  
  /* Responsive */
  @media (max-width: 768px) {
    .admin-container {
      flex-direction: column;
    }
    .admin-sidebar {
      width: 100%;
      height: auto;
      position: relative;
    }
  }
</style>

<div class="admin-sidebar p-3">
  <div class="text-center text-white mb-4">
    <i class="fas fa-hospital-user fa-3x mb-2"></i>
    <h4>MediLab</h4>
    <p class="small">Admin Portal</p>
  </div>
  <hr class="text-white">
  <nav class="nav flex-column">
    <a class="nav-link" href="${pageContext.request.contextPath}/admin/dashboard">
      <i class="fas fa-tachometer-alt"></i> Dashboard
    </a>
    <a class="nav-link" href="${pageContext.request.contextPath}/admin/doctor?action=list">
      <i class="fas fa-user-md"></i> Doctors
    </a>
    <a class="nav-link" href="${pageContext.request.contextPath}/admin/patient?action=list">
      <i class="fas fa-users"></i> Patients
    </a>
    <a class="nav-link" href="${pageContext.request.contextPath}/admin/appointment?action=list">
      <i class="fas fa-calendar-check"></i> Appointments
    </a>
    <a class="nav-link" href="${pageContext.request.contextPath}/admin/department?action=list">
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