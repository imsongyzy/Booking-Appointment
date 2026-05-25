<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<div class="d-flex justify-content-between align-items-center mb-4">
    <h2><i class="fas fa-users me-2"></i> Manage Patients</h2>
    <a href="${pageContext.request.contextPath}/admin/patient?action=add" class="btn btn-primary">
        <i class="fas fa-plus me-2"></i> Add New Patient
    </a>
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

<!-- Search Form -->
<div class="card mb-4">
    <div class="card-body">
        <form method="get" action="${pageContext.request.contextPath}/admin/patient" class="row g-3">
            <input type="hidden" name="action" value="list">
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

<!-- Patients Table -->
<div class="card">
    <div class="card-header bg-white">
        <h5 class="mb-0"><i class="fas fa-list me-2"></i> Patient List</h5>
    </div>
    <div class="card-body p-0">
        <div class="table-responsive">
            <table class="table table-hover mb-0">
                <thead class="table-dark">
                    <tr>
                        <th>ID</th>
                        <th>Name</th>
                        <th>Gender</th>
                        <th>Age</th>
                        <th>Phone</th>
                        <th>Email</th>
                        <th>Blood Group</th>
                        <th>Registration Date</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <c:choose>
                        <c:when test="${empty patients}">
                            <tr>
                                <td colspan="9" class="text-center py-4">
                                    <i class="fas fa-info-circle me-2"></i> No patients found.
                                侧
                            </tr>
                        </c:when>
                        <c:otherwise>
                            <c:forEach items="${patients}" var="patient">
                                <tr>
                                    <td>${patient.id}</td>
                                    <td>
                                        <i class="fas fa-user-circle me-2 text-primary"></i>
                                        ${patient.name}
                                    </td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${patient.gender == 'Male'}">
                                                <span class="badge bg-info"><i class="fas fa-mars me-1"></i> Male</span>
                                            </c:when>
                                            <c:when test="${patient.gender == 'Female'}">
                                                <span class="badge bg-warning"><i class="fas fa-venus me-1"></i> Female</span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="badge bg-secondary">${patient.gender}</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td>${patient.age}</td>
                                    <td>${patient.phone}</td>
                                    <td>${patient.email}</td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${not empty patient.bloodGroup}">
                                                <span class="badge bg-danger">${patient.bloodGroup}</span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="text-muted">-</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td>${patient.registrationDate}</td>
                                    <td>
                                        <a href="${pageContext.request.contextPath}/admin/patient?action=edit&id=${patient.id}" 
                                           class="btn btn-sm btn-warning me-1">
                                            <i class="fas fa-edit"></i> Edit
                                        </a>
                                        <button onclick="confirmDelete(${patient.id}, '${patient.name}')" 
                                                class="btn btn-sm btn-danger">
                                            <i class="fas fa-trash"></i> Delete
                                        </button>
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
    function confirmDelete(id, name) {
        if(confirm('Are you sure you want to delete patient: ' + name + '?')) {
            window.location.href = '${pageContext.request.contextPath}/admin/patient?action=delete&id=' + id;
        }
    }
</script>