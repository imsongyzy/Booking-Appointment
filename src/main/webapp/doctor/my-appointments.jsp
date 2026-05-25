<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<div class="d-flex justify-content-between align-items-center mb-4">
    <h2><i class="fas fa-calendar-check me-2"></i> My Appointments</h2>
    <a href="${pageContext.request.contextPath}/doctor/dashboard" class="btn btn-secondary">
        <i class="fas fa-arrow-left me-2"></i> Back
    </a>
</div>

<!-- Success/Error Messages -->
<c:if test="${not empty sessionScope.successMsg}">
    <div class="alert alert-success">${sessionScope.successMsg}</div>
    <c:remove var="successMsg" scope="session" />
</c:if>

<c:if test="${not empty sessionScope.errorMsg}">
    <div class="alert alert-danger">${sessionScope.errorMsg}</div>
    <c:remove var="errorMsg" scope="session" />
</c:if>

<!-- Search Form -->
<div class="card mb-4">
    <div class="card-body">
        <form method="get" action="${pageContext.request.contextPath}/doctor/my-appointments" class="row g-3">
            <input type="hidden" name="mode" value="list">
            <div class="col-md-10">
                <input type="text" name="search" class="form-control" 
                       placeholder="Search by patient name..." value="${searchKeyword}">
            </div>
            <div class="col-md-2">
                <button type="submit" class="btn btn-primary w-100">
                    <i class="fas fa-search me-2"></i> Search
                </button>
            </div>
        </form>
    </div>
</div>

<!-- Appointments Table -->
<div class="card">
    <div class="card-header bg-white">
        <h5 class="mb-0"><i class="fas fa-list me-2"></i> Appointment List</h5>
    </div>
    <div class="card-body p-0">
        <div class="table-responsive">
            <table class="table table-hover mb-0">
                <thead class="table-dark">
                    <tr>
                        <th>Date</th>
                        <th>Time</th>
                        <th>Patient</th>
                        <th>Status</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <c:choose>
                        <c:when test="${empty appointments}">
                            <tr>
                                <td colspan="5" class="text-center py-4">
                                    No appointments found.
                                侧
                            </tr>
                        </c:when>
                        <c:otherwise>
                            <c:forEach items="${appointments}" var="app">
                                <tr>
                                    <td>${app.date}</td>
                                    <td>${app.time}</td>
                                    <td>${app.patientName}</td>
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
                                            <c:otherwise>
                                                <span class="badge bg-secondary">${app.status}</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td>
                                        <c:if test="${app.status == 'PENDING'}">
                                            <a href="${pageContext.request.contextPath}/doctor/my-appointments?mode=accept&id=${app.id}" 
                                               class="btn btn-sm btn-success me-1"
                                               onclick="return confirm('Accept this appointment?')">
                                                <i class="fas fa-check"></i> Accept
                                            </a>
                                            <a href="${pageContext.request.contextPath}/doctor/my-appointments?mode=cancel&id=${app.id}" 
                                               class="btn btn-sm btn-danger"
                                               onclick="return confirm('Cancel this appointment?')">
                                                <i class="fas fa-times"></i> Cancel
                                            </a>
                                        </c:if>
                                        <c:if test="${app.status == 'CONFIRMED'}">
                                            <span class="text-muted">Waiting for completion</span>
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