<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<div class="container py-4">
    
    <!-- Welcome Section -->
    <div class="row">
        <div class="col-md-12">
            <div class="alert alert-success">
                <h3><i class="fas fa-user-circle me-2"></i> Welcome, ${sessionScope.user.name}!</h3>
                <p class="mb-0">You are logged in as <strong>${sessionScope.user.role}</strong> | Email: ${sessionScope.user.email}</p>
            </div>
        </div>
    </div>
    
    <!-- Quick Actions Cards -->
    <div class="row mt-4">
        <div class="col-md-3 mb-3">
            <div class="card text-center h-100 shadow-sm">
                <div class="card-body">
                    <i class="fas fa-calendar-plus fa-3x text-primary mb-3"></i>
                    <h4>Book Appointment</h4>
                    <p>Schedule appointment with our specialist doctors</p>
                    <a href="${pageContext.request.contextPath}/patient/book-appointment" class="btn btn-primary w-100">
                        <i class="fas fa-plus-circle me-2"></i> Book Now
                    </a>
                </div>
            </div>
        </div>
        
        <div class="col-md-3 mb-3">
            <div class="card text-center h-100 shadow-sm">
                <div class="card-body">
                    <i class="fas fa-calendar-check fa-3x text-success mb-3"></i>
                    <h4>My Appointments</h4>
                    <p>View all your appointment history and status</p>
                    <a href="${pageContext.request.contextPath}/patient/my-appointments" class="btn btn-success w-100">
                        <i class="fas fa-list me-2"></i> View All
                    </a>
                </div>
            </div>
        </div>
        
                
        <div class="col-md-3 mb-3">
            <div class="card text-center h-100 shadow-sm">
                <div class="card-body">
                    <i class="fas fa-user-md fa-3x text-info mb-3"></i>
                    <h4>Our Doctors</h4>
                    <p>Browse and find doctors by specialization</p>
                    <a href="${pageContext.request.contextPath}/patient/doctors" class="btn btn-info w-100">
                        <i class="fas fa-search me-2"></i> View Doctors
                    </a>
                </div>
            </div>
        </div>
    </div>
    
    <!-- Upcoming Appointments Section -->
    <div class="row mt-4">
        <div class="col-md-12">
            <div class="card shadow-sm">
                <div class="card-header bg-primary text-white">
                    <h5 class="mb-0"><i class="fas fa-clock me-2"></i> Upcoming Appointments</h5>
                </div>
                <div class="card-body">
                    <c:choose>
                        <c:when test="${empty upcomingAppointments}">
                            <div class="text-center py-4">
                                <i class="fas fa-calendar-times fa-3x text-muted mb-2"></i>
                                <p class="text-muted mb-0">No upcoming appointments.</p>
                                <a href="${pageContext.request.contextPath}/patient/book-appointment" class="btn btn-sm btn-primary mt-2">
                                    <i class="fas fa-plus-circle me-2"></i> Book an Appointment
                                </a>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <div class="table-responsive">
                                <table class="table table-hover">
                                    <thead class="table-light">
                                        <tr>
                                            <th>Date</th>
                                            <th>Time</th>
                                            <th>Doctor</th>
                                            <th>Specialization</th>
                                            <th>Status</th>
                                            <th>Action</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <c:forEach items="${upcomingAppointments}" var="app">
                                            <tr>
                                                <td>${app.date}</td>
                                                <td>${app.time}</td>
                                                <td>Dr. ${app.doctorName}</td>
                                                <td>${app.specialization}</td>
                                                <td>
                                                    <c:choose>
                                                        <c:when test="${app.status == 'PENDING'}">
                                                            <span class="badge bg-warning text-dark">PENDING</span>
                                                        </c:when>
                                                        <c:when test="${app.status == 'CONFIRMED'}">
                                                            <span class="badge bg-success">CONFIRMED</span>
                                                        </c:when>
                                                        <c:when test="${app.status == 'CANCELLED'}">
                                                            <span class="badge bg-danger">CANCELLED</span>
                                                        </c:when>
                                                        <c:when test="${app.status == 'COMPLETED'}">
                                                            <span class="badge bg-info">COMPLETED</span>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <span class="badge bg-secondary">${app.status}</span>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </td>
                                                <td>
                                                    <c:if test="${app.status == 'PENDING'}">
                                                        <a href="${pageContext.request.contextPath}/patient/cancel-appointment?id=${app.id}" 
                                                           class="btn btn-sm btn-danger"
                                                           onclick="return confirm('Are you sure you want to cancel this appointment?')">
                                                            <i class="fas fa-times"></i> Cancel
                                                        </a>
                                                    </c:if>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                    </tbody>
                                </table>
                            </div>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </div>
    </div>
    
    <!-- Recent Appointment History -->
    <div class="row mt-4">
        <div class="col-md-12">
            <div class="card shadow-sm">
                <div class="card-header bg-secondary text-white">
                    <h5 class="mb-0"><i class="fas fa-history me-2"></i> Recent Appointment History</h5>
                </div>
                <div class="card-body">
                    <c:choose>
                        <c:when test="${empty myAppointments}">
                            <div class="text-center py-3">
                                <i class="fas fa-inbox fa-2x text-muted mb-2"></i>
                                <p class="text-muted mb-0">No appointment history found.</p>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <div class="table-responsive">
                                <table class="table table-sm">
                                    <thead class="table-light">
                                        <tr>
                                            <th>Date</th>
                                            <th>Doctor</th>
                                            <th>Status</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <c:forEach items="${myAppointments}" var="app" begin="0" end="4">
                                            <tr>
                                                <td>${app.date}</td>
                                                <td>Dr. ${app.doctorName}</td>
                                                <td>
                                                    <c:choose>
                                                        <c:when test="${app.status == 'COMPLETED'}">
                                                            <span class="badge bg-info">COMPLETED</span>
                                                        </c:when>
                                                        <c:when test="${app.status == 'CANCELLED'}">
                                                            <span class="badge bg-danger">CANCELLED</span>
                                                        </c:when>
                                                        <c:when test="${app.status == 'PENDING'}">
                                                            <span class="badge bg-warning text-dark">PENDING</span>
                                                        </c:when>
                                                        <c:when test="${app.status == 'CONFIRMED'}">
                                                            <span class="badge bg-success">CONFIRMED</span>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <span class="badge bg-secondary">${app.status}</span>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                    </tbody>
                                </table>
                            </div>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </div>
    </div>
</div>