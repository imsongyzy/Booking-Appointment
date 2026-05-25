<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<div class="d-flex justify-content-between align-items-center mb-4">
    <h2><i class="fas fa-tachometer-alt me-2"></i> Doctor Dashboard</h2>
    <div class="text-muted">
        Welcome, Dr. ${sessionScope.doctor.name}
    </div>
</div>

<!-- Stats Cards -->
<div class="row mb-4">
    <div class="col-md-4 mb-3">
        <div class="card bg-primary text-white">
            <div class="card-body">
                <div class="d-flex justify-content-between align-items-center">
                    <div>
                        <h6 class="mb-0">Today's Appointments</h6>
                        <h2 class="mb-0 mt-2">${todayCount}</h2>
                    </div>
                    <i class="fas fa-calendar-day fa-3x opacity-50"></i>
                </div>
            </div>
        </div>
    </div>
    <div class="col-md-4 mb-3">
        <div class="card bg-success text-white">
            <div class="card-body">
                <div class="d-flex justify-content-between align-items-center">
                    <div>
                        <h6 class="mb-0">My Patients</h6>
                        <h2 class="mb-0 mt-2">${myPatientCount}</h2>
                    </div>
                    <i class="fas fa-users fa-3x opacity-50"></i>
                </div>
            </div>
        </div>
    </div>
    <div class="col-md-4 mb-3">
        <div class="card bg-info text-white">
            <div class="card-body">
                <div class="d-flex justify-content-between align-items-center">
                    <div>
                        <h6 class="mb-0">Completed</h6>
                        <h2 class="mb-0 mt-2">${doneCount}</h2>
                    </div>
                    <i class="fas fa-check-circle fa-3x opacity-50"></i>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- Today's Appointments -->
<div class="card">
    <div class="card-header bg-white">
        <h5 class="mb-0"><i class="fas fa-clock me-2"></i> Today's Appointments</h5>
    </div>
    <div class="card-body p-0">
        <div class="table-responsive">
            <table class="table table-hover mb-0">
                <thead class="table-dark">
                    <tr>
                        <th>Time</th>
                        <th>Patient Name</th>
                        <th>Phone</th>
                        <th>Status</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>
                    <c:choose>
                        <c:when test="${empty todayList}">
                            <tr>
                                <td colspan="5" class="text-center py-4">
                                    No appointments today.
                            </tr>
                        </c:when>
                        <c:otherwise>
                            <c:forEach items="${todayList}" var="app">
                                <tr>
                                    <td>${app.time}</td>
                                    <td>${app.patientName}</td>
                                    <td>${app.patientPhone}</td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${app.status == 'PENDING'}">
                                                <span class="badge bg-warning">PENDING</span>
                                            </c:when>
                                            <c:when test="${app.status == 'CONFIRMED'}">
                                                <span class="badge bg-success">CONFIRMED</span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="badge bg-secondary">${app.status}</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td>
                                        <c:if test="${app.status == 'CONFIRMED'}">
                                            <a href="${pageContext.request.contextPath}/doctor/dashboard?mode=COMPLETE&id=${app.id}" 
										       class="btn btn-sm btn-success"
										       onclick="return confirm('Complete this appointment?')">
										        Complete
										    </a>
                                        </c:if>
                                    </td>
                                </tr>
                            </c:forEach>
                        </c:otherwise>
                    </c:choose>
                </tbody>
            </table>
        </div>
    </div>
</div>