<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<header id="header" class="header">
    <div class="topbar">
        <div class="container">
            <div class="d-flex justify-content-between align-items-center">
                <div class="contact-info">
                    <i class="bi bi-envelope me-2"></i>
                    <a href="mailto:contact@hospital.com">songdawson@gmail.com</a>
                    <i class="bi bi-phone ms-3 me-2"></i>
                    <span>+95 9940560986</span>
                </div>
                <div class="social-links">
                    <a href="#"><i class="bi bi-twitter-x"></i></a>
                    <a href="#"><i class="bi bi-facebook"></i></a>
                    <a href="#"><i class="bi bi-instagram"></i></a>
                    <a href="#"><i class="bi bi-linkedin"></i></a>
                </div>
            </div>
        </div>
    </div>

    <div class="branding">
        <div class="container">
            <div class="d-flex justify-content-between align-items-center">
                <a href="${pageContext.request.contextPath}/home" class="logo">
                    <h1 class="sitename">MediLab</h1>
                </a>
                <nav class="navmenu">
                    <ul>
                        <!-- Public website links - always go to home with anchor -->
                        <li><a href="${pageContext.request.contextPath}/home">Home</a></li>
                        <li><a href="${pageContext.request.contextPath}/home#about">About</a></li>
                        <li><a href="${pageContext.request.contextPath}/home#services">Services</a></li>
                        <li><a href="${pageContext.request.contextPath}/home#departments">Departments</a></li>
                        <li><a href="${pageContext.request.contextPath}/home#doctors">Doctors</a></li>
                        <li><a href="${pageContext.request.contextPath}/home#contact">Contact</a></li>
                        
                        <!-- Show different based on login status -->
                        <c:choose>
                            <c:when test="${not empty sessionScope.user}">
                                <!-- Logged in user: show name and logout -->
                                <li class="dropdown">
                                    <a href="#" class="dropdown-toggle">${sessionScope.user.name}</a>
                                    <ul class="dropdown-menu">
                                        <li><a href="${pageContext.request.contextPath}/patient/dashboard">My Dashboard</a></li>
                                        <li><a href="${pageContext.request.contextPath}/login?mode=LOGOUT">Logout</a></li>
                                    </ul>
                                </li>
                            </c:when>
                            <c:otherwise>
                                <!-- Not logged in: show login -->
                                <li><a href="${pageContext.request.contextPath}/login">Login</a></li>
                            </c:otherwise>
                        </c:choose>
                    </ul>
                    <i class="mobile-nav-toggle d-xl-none bi bi-list"></i>
                </nav>

                <!-- Make Appointment Button -->
                <c:if test="${empty sessionScope.user}">
                    <a class="cta-btn" href="${pageContext.request.contextPath}/login">Make an Appointment</a>
                </c:if>
                <c:if test="${not empty sessionScope.user}">
                    <a class="cta-btn" href="${pageContext.request.contextPath}/patient/book-appointment">Book Appointment</a>
                </c:if>
            </div>
        </div>
    </div>
</header>

<style>
    /* Simple dropdown styling */
    .dropdown {
        position: relative;
    }
    .dropdown .dropdown-menu {
        display: none;
        position: absolute;
        background: white;
        min-width: 150px;
        box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        border-radius: 5px;
        padding: 5px 0;
        z-index: 1000;
    }
    .dropdown:hover .dropdown-menu {
        display: block;
    }
    .dropdown-menu li {
        list-style: none;
    }
    .dropdown-menu li a {
        display: block;
        padding: 8px 20px;
        color: #333;
        text-decoration: none;
    }
    .dropdown-menu li a:hover {
        background: #f0f0f0;
    }
</style>