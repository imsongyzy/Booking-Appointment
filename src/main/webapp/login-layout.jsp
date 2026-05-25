<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${pageTitle} | Hospital HMS</title>
    
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    
    <style>
        body {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            font-family: 'Roboto', sans-serif;
        }
        .back-home {
            position: fixed;
            top: 20px;
            left: 20px;
            z-index: 100;
        }
        .back-home a {
            color: white;
            text-decoration: none;
            background: rgba(0,0,0,0.3);
            padding: 8px 16px;
            border-radius: 30px;
            transition: all 0.3s;
        }
        .back-home a:hover {
            background: rgba(0,0,0,0.5);
        }
    </style>
</head>
<body>

<!-- Back to Home Button -->
<div class="back-home">
    <a href="${pageContext.request.contextPath}/home">
        <i class="fas fa-arrow-left me-2"></i> Back to Home
    </a>
</div>

<!-- Main Content -->
<main>
    <jsp:include page="${pageContent}" />
</main>

<!-- Scripts -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>