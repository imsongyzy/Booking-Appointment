<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<div class="d-flex justify-content-between align-items-center mb-4">
    <h2><i class="fas fa-building me-2"></i> Manage Departments</h2>
    <a href="${pageContext.request.contextPath}/admin/department?action=add" class="btn btn-primary">
        <i class="fas fa-plus me-2"></i> Add New Department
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
        <form method="get" action="${pageContext.request.contextPath}/admin/department" class="row g-3">
            <input type="hidden" name="action" value="list">
            <div class="col-md-10 col-sm-8">
                <input type="text" name="search" class="form-control" 
                       placeholder="Search by department name..." value="${searchKeyword}">
            </div>
            <div class="col-md-2 col-sm-4">
                <button type="submit" class="btn btn-primary w-100">
                    <i class="fas fa-search me-2"></i> Search
                </button>
            </div>
        </form>
    </div>
</div>

<!-- Departments Table - Responsive Wrapper -->
<div class="card">
    <div class="card-header bg-white">
        <h5 class="mb-0"><i class="fas fa-list me-2"></i> Department List</h5>
    </div>
    <div class="card-body">
        <!-- Add responsive wrapper with overflow auto -->
        <div style="overflow-x: auto; -webkit-overflow-scrolling: touch;">
            <table class="table table-hover mb-0" style="min-width: 600px; width: 100%;">
                <thead class="table-dark">
                    <tr>
                        <th style="width: 5%;">ID</th>
                        <th style="width: 25%;">Name</th>
                        <th style="width: 50%;">Description</th>
                        <th style="width: 20%;">Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <c:choose>
                        <c:when test="${empty departments}">
                            <tr>
                                <td colspan="4" class="text-center py-4">
                                    <i class="fas fa-info-circle me-2"></i> No departments found.
                                侧
                            </tr>
                        </c:when>
                        <c:otherwise>
                            <c:forEach items="${departments}" var="dept">
                                <tr>
                                    <td>${dept.id}</td>
                                    <td>
                                        <i class="fas fa-building me-2 text-primary"></i>
                                        ${dept.name}
                                    </td>
                                    <td>${dept.description}</td>
                                    <td>
                                        <a href="${pageContext.request.contextPath}/admin/department?action=edit&id=${dept.id}" 
                                           class="btn btn-sm btn-warning me-1">
                                            <i class="fas fa-edit"></i> Edit
                                        </a>
                                        <button onclick="confirmDelete(${dept.id}, '${dept.name}')" 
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
        if(confirm('Are you sure you want to delete department: ' + name + '?')) {
            window.location.href = '${pageContext.request.contextPath}/admin/department?action=delete&id=' + id;
        }
    }
</script>