<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<div class="d-flex justify-content-between align-items-center mb-4">
    <h2><i class="fas fa-calendar-check me-2"></i> Manage Appointments</h2>
</div>

<!-- Success/Error Messages -->
<c:if test="${not empty sessionScope.successMessage}">
    <div class="alert alert-success alert-dismissible fade show">
        <i class="fas fa-check-circle me-2"></i> ${sessionScope.successMessage}
        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
    </div>
    <c:remove var="successMessage" scope="session" />
</c:if>

<c:if test="${not empty sessionScope.errorMessage}">
    <div class="alert alert-danger alert-dismissible fade show">
        <i class="fas fa-exclamation-circle me-2"></i> ${sessionScope.errorMessage}
        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
    </div>
    <c:remove var="errorMessage" scope="session" />
</c:if>

<!-- Filter Section -->
<div class="card mb-4">
    <div class="card-header bg-white">
        <h5 class="mb-0"><i class="fas fa-filter me-2"></i> Filter Appointments</h5>
    </div>
    <div class="card-body">
        <div class="row">
            <div class="col-md-5">
                <form method="get" action="${pageContext.request.contextPath}/admin/appointment" class="d-flex gap-2">
                    <input type="hidden" name="mode" value="list">
                    <input type="date" name="filterDate" class="form-control" value="${filterDate}">
                    <button type="submit" class="btn btn-primary">
                        <i class="fas fa-search me-2"></i> Filter by Date
                    </button>
                </form>
            </div>
            <div class="col-md-5">
                <form method="get" action="${pageContext.request.contextPath}/admin/appointment" class="d-flex gap-2">
                    <input type="hidden" name="mode" value="list">
                    <select name="filterStatus" class="form-select">
                        <option value="">-- All Status --</option>
                        <option value="PENDING" ${filterStatus == 'PENDING' ? 'selected' : ''}>PENDING</option>
                        <option value="CONFIRMED" ${filterStatus == 'CONFIRMED' ? 'selected' : ''}>CONFIRMED</option>
                        <option value="CANCELLED" ${filterStatus == 'CANCELLED' ? 'selected' : ''}>CANCELLED</option>
                        <option value="COMPLETED" ${filterStatus == 'COMPLETED' ? 'selected' : ''}>COMPLETED</option>
                    </select>
                    <button type="submit" class="btn btn-primary">
                        <i class="fas fa-search me-2"></i> Filter by Status
                    </button>
                </form>
            </div>
            <div class="col-md-2">
                <a href="${pageContext.request.contextPath}/admin/appointment?mode=list" class="btn btn-secondary w-100">
                    <i class="fas fa-sync-alt me-2"></i> Reset
                </a>
            </div>
        </div>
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
                        <th>ID</th>
                        <th>Patient</th>
                        <th>Doctor</th>
                        <th>Specialization</th>
                        <th>Date</th>
                        <th>Time</th>
                        <th>Status</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <c:choose>
                        <c:when test="${empty appointments}">
                            <tr>
                                <td colspan="8" class="text-center py-4">
                                    <i class="fas fa-info-circle me-2"></i> No appointments found.
                                侧
                            </tr>
                        </c:when>
                        <c:otherwise>
                            <c:forEach items="${appointments}" var="app">
                                <tr>
                                    <td>${app.id}</td>
                                    <td>
                                        <i class="fas fa-user-circle me-2 text-primary"></i>
                                        ${app.patientName}
                                    </td>
                                    <td>
                                        <i class="fas fa-user-md me-2 text-info"></i>
                                        Dr. ${app.doctorName}
                                    </td>
                                    <td>${app.specialization}</td>
                                    <td>${app.date}</td>
                                    <td>${app.time}</td>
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
                                        <!-- Status Dropdown - Only for changing status -->
                                        <c:if test="${app.status != 'CANCELLED' && app.status != 'COMPLETED'}">
                                            <select class="form-select form-select-sm mb-2" onchange="updateStatus(${app.id}, this.value)">
                                                <option value="">Change Status</option>
                                                <option value="CONFIRMED">CONFIRMED</option>
                                                <option value="CANCELLED">CANCELLED</option>
                                                <c:if test="${app.status == 'CONFIRMED'}">
                                                    <option value="COMPLETED">COMPLETED</option>
                                                </c:if>
                                            </select>
                                        </c:if>
                                        
                                        <!-- Cancel Button for PENDING appointments -->
                                        <c:if test="${app.status == 'PENDING'}">
                                            <button onclick="cancelAppointment(${app.id})" class="btn btn-sm btn-danger w-100">
                                                <i class="fas fa-times"></i> Cancel
                                            </button>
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

<script>
    function updateStatus(id, status) {
        if(status && status !== '') {
            if(confirm('Change appointment status to ' + status + '?')) {
                window.location.href = '${pageContext.request.contextPath}/admin/appointment?mode=updateStatus&id=' + id + '&status=' + status;
            }
        }
    }
    
    function cancelAppointment(id) {
        if(confirm('Are you sure want to cancel this appointment?')) {
            window.location.href = '${pageContext.request.contextPath}/admin/appointment?mode=updateStatus&id=' + id + '&status=CANCELLED';
        }
    }
</script>