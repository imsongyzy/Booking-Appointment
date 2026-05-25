<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${pageTitle} | Doctor Portal</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            font-family: 'Roboto', sans-serif;
        }
        
        
        .sidebar {
            background: linear-gradient(135deg, #1a1a2e 0%, #16213e 100%);
            min-height: 100vh;
            position: fixed;
            left: 0;
            top: 0;
            width: 270px;
            box-shadow: 2px 0 10px rgba(0,0,0,0.1);
        }
        
        .sidebar .nav-link {
            color: rgba(255,255,255,0.75);
            padding: 12px 20px;
            margin: 5px 0;
            border-radius: 10px;
            transition: all 0.3s;
            display: block;
            text-decoration: none;
            font-size: 15px;
        }
        
        .sidebar .nav-link:hover {
            background: rgba(255,255,255,0.1);
            color: white;
            transform: translateX(5px);
        }
        
        .sidebar .nav-link i {
            margin-right: 12px;
            width: 25px;
            font-size: 16px;
        }
        
        
        .main-content {
            margin-left: 270px;
            padding: 25px;
            min-height: 100vh;
        }
        
      
        .stats-card {
            background: white;
            border-radius: 15px;
            padding: 20px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.08);
            transition: transform 0.3s;
        }
        
        .stats-card:hover {
            transform: translateY(-5px);
        }
        
      
        .logout-btn {
            background: rgba(255,255,255,0.1);
            border: none;
            color: white;
            padding: 10px 20px;
            border-radius: 10px;
            width: 100%;
            cursor: pointer;
            transition: all 0.3s;
            font-weight: 500;
        }
        
        .logout-btn:hover {
            background: rgba(255,255,255,0.2);
        }
        
      
        .table-custom {
            background: white;
            border-radius: 12px;
            overflow: hidden;
        }
        
        .table-custom thead {
            background: #1a1a2e;
            color: white;
        }
        
    
        @media (max-width: 768px) {
            .sidebar {
                width: 100%;
                position: relative;
                min-height: auto;
            }
            .main-content {
                margin-left: 0;
            }
        }
        
  
        .badge-pending {
            background: #ffc107;
            color: #000;
            padding: 5px 12px;
            border-radius: 20px;
            font-size: 12px;
        }
        
        .badge-confirmed {
            background: #28a745;
            color: white;
            padding: 5px 12px;
            border-radius: 20px;
            font-size: 12px;
        }
        
        .badge-completed {
            background: #17a2b8;
            color: white;
            padding: 5px 12px;
            border-radius: 20px;
            font-size: 12px;
        }
        
        .badge-cancelled {
            background: #dc3545;
            color: white;
            padding: 5px 12px;
            border-radius: 20px;
            font-size: 12px;
        }
    </style>
</head>
<body>


<div class="sidebar p-3">
    <div class="text-center text-white mb-4">
        <i class="fas fa-user-md fa-3x mb-2"></i>
        <h4 class="mb-1">MediLab</h4>
        <p class="small opacity-75">Doctor Portal</p>
    </div>
    <hr class="text-white opacity-25">
    <nav class="nav flex-column">
        <a class="nav-link" href="${pageContext.request.contextPath}/doctor/dashboard">
            <i class="fas fa-tachometer-alt"></i> Dashboard
        </a>
        <a class="nav-link" href="${pageContext.request.contextPath}/doctor/my-appointments">
            <i class="fas fa-calendar-check"></i> My Appointments
        </a>
        <a class="nav-link" href="${pageContext.request.contextPath}/doctor/profile">
            <i class="fas fa-user-circle"></i> My Profile
        </a>
    </nav>
    <hr class="text-white opacity-25">
    <div class="mt-auto">
        <form action="${pageContext.request.contextPath}/login" method="get">
            <input type="hidden" name="mode" value="LOGOUT">
            <button type="submit" class="logout-btn">
                <i class="fas fa-sign-out-alt me-2"></i> Logout
            </button>
        </form>
    </div>
</div>

<div class="main-content">
    <jsp:include page="${pageContent}" />
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>