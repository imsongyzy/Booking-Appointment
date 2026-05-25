<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Login | Hospital HMS</title>
<!-- Bootstrap CSS -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
<!-- Font Awesome -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
<style>
  body {
    background: linear-gradient(135deg, #1e3c72 0%, #2a5298 100%);
    min-height: 100vh;
  }
  .admin-card {
    border-radius: 1rem;
    border: none;
    box-shadow: 0 15px 35px rgba(0,0,0,0.2);
  }
  .admin-header {
    background: linear-gradient(135deg, #1e3c72 0%, #2a5298 100%);
    color: white;
    padding: 25px;
    text-align: center;
    border-radius: 1rem 1rem 0 0;
  }
  .login-btn {
    background: linear-gradient(135deg, #1e3c72 0%, #2a5298 100%);
    border: none;
    transition: transform 0.3s;
  }
  .login-btn:hover {
    transform: translateY(-2px);
    background: linear-gradient(135deg, #2a5298 0%, #1e3c72 100%);
  }
  .form-control:focus {
    border-color: #2a5298;
    box-shadow: 0 0 0 0.2rem rgba(42, 82, 152, 0.25);
  }
</style>
</head>
<body>

<section class="vh-100 d-flex align-items-center">
  <div class="container">
    <div class="row d-flex justify-content-center">
      <div class="col col-xl-5 col-lg-6 col-md-8">
        <div class="card admin-card">
          <div class="admin-header">
            <i class="fas fa-user-shield fa-3x mb-2"></i>
            <h2 class="fw-bold mb-0">Admin Portal</h2>
            <p class="mt-2 mb-0">Hospital Management System</p>
          </div>
          <div class="card-body p-4 p-lg-5">

            <c:if test="${not empty loginError}">
              <div class="alert alert-danger alert-dismissible fade show" role="alert">
                <i class="fas fa-exclamation-triangle me-2"></i> Invalid email or password!
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
              </div>
            </c:if>

            <form action="${pageContext.request.contextPath}/admin/login" method="post">
              <input type="hidden" name="mode" value="CHECK">

              <div class="text-center mb-4">
                <i class="fas fa-lock fa-2x" style="color: #2a5298;"></i>
                <h4 class="mt-2" style="color: #1e3c72;">Admin Login</h4>
              </div>

              <div class="mb-3">
                <label class="form-label">Email Address</label>
                <input type="email" name="email" class="form-control form-control-lg" required>
              </div>

              <div class="mb-3">
                <label class="form-label">Password</label>
                <input type="password" name="password" class="form-control form-control-lg" required>
              </div>

              <button type="submit" class="btn btn-primary btn-lg w-100 login-btn">
                <i class="fas fa-sign-in-alt me-2"></i> Login
              </button>

              <div class="text-center mt-3">
                <a href="${pageContext.request.contextPath}/home" class="text-muted small">
                  <i class="fas fa-arrow-left me-1"></i> Back to Home
                </a>
              </div>
            </form>

          </div>
        </div>
      </div>
    </div>
  </div>
</section>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>