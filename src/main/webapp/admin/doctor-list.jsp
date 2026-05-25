<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<div class="d-flex justify-content-between align-items-center mb-4 flex-wrap gap-2">
    <h2><i class="fas fa-user-md me-2"></i> Manage Doctors</h2>
    <a href="${pageContext.request.contextPath}/admin/doctor?action=add" class="btn btn-primary">
        <i class="fas fa-plus me-2"></i> Add New Doctor
    </a>
</div>

<!-- Success/Error Messages -->
<c:if test="${not empty sessionScope.successMessage}">
    <div class="alert alert-success alert-dismissible fade show">
        ${sessionScope.successMessage}
        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
    </div>
    <c:remove var="successMessage" scope="session" />
</c:if>

<c:if test="${not empty sessionScope.errorMessage}">
    <div class="alert alert-danger alert-dismissible fade show">
        ${sessionScope.errorMessage}
        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
    </div>
    <c:remove var="errorMessage" scope="session" />
</c:if>

<!-- Search Form -->
<div class="card mb-4">
    <div class="card-body">
        <form method="get" action="${pageContext.request.contextPath}/admin/doctor" class="row g-3">
            <input type="hidden" name="action" value="list">
            <div class="col-md-9 col-sm-8">
                <input type="text" name="search" class="form-control" placeholder="Search by doctor name..." 
                       value="${searchKeyword}">
            </div>
            <div class="col-md-3 col-sm-4">
                <button type="submit" class="btn btn-primary w-100">
                    <i class="fas fa-search me-2"></i> Search
                </button>
            </div>
        </form>
    </div>
</div>

<!-- Doctors Table - Responsive Wrapper -->
<div class="card">
    <div class="card-body p-0">
        <div style="overflow-x: auto;">
            <table class="table table-hover mb-0" style="min-width: 600px;">
                <thead class="table-dark">
                    <tr>
                        <th>ID</th>
                        <th>Name</th>
                        <th>Specialization</th>
                        <th>Department ID</th>
                        <th>User ID</th>
                        <th style="min-width: 150px;">Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <c:choose>
                        <c:when test="${empty doctors}">
                            <tr>
                                <td colspan="6" class="text-center py-4">
                                    <i class="fas fa-info-circle me-2"></i> No doctors found.
                                侧
                            </tr>
                        </c:when>
                        <c:otherwise>
                            <c:forEach items="${doctors}" var="doctor">
                                <tr>
                                    <td>${doctor.id}</td>
                                    <td><i class="fas fa-user-circle me-2 text-primary"></i>${doctor.name}</td>
                                    <td>${doctor.specialization}</td>
                                    <td>${doctor.departmentId}</td>
                                    <td>${doctor.userId}</td>
                                    <td>
                                        <a href="${pageContext.request.contextPath}/admin/doctor?action=edit&id=${doctor.id}" 
                                           class="btn btn-sm btn-warning me-1">
                                            <i class="fas fa-edit"></i> Edit
                                        </a>
                                        <button onclick="confirmDelete(${doctor.id}, '${doctor.name}')" 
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
        if(confirm('Are you sure you want to delete doctor: ' + name + '?')) {
            window.location.href = '${pageContext.request.contextPath}/admin/doctor?action=delete&id=' + id;
        }
    }
</script>