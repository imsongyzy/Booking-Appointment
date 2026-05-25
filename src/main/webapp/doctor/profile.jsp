<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<div class="container py-4">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h2><i class="fas fa-user-circle me-2"></i> My Profile</h2>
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
    
    <div class="row">
        <!-- Profile Info Card -->
        <div class="col-md-6 mb-4">
            <div class="card">
                <div class="card-header bg-primary text-white">
                    <h5 class="mb-0"><i class="fas fa-info-circle me-2"></i> Personal Information</h5>
                </div>
                <div class="card-body">
                    <form action="${pageContext.request.contextPath}/doctor/profile" method="post">
                        <input type="hidden" name="mode" value="updateProfile">
                        
                        <div class="mb-3">
                            <label class="form-label">Name</label>
                            <input type="text" class="form-control" value="${user.name}" readonly disabled>
                        </div>
                        
                        <div class="mb-3">
                            <label class="form-label">Email</label>
                            <input type="email" class="form-control" value="${user.email}" readonly disabled>
                        </div>
                        
                        <div class="mb-3">
                            <label class="form-label">Specialization</label>
                            <select name="specialization" class="form-select">
                                <option value="Cardiology" ${doctor.specialization == 'Cardiology' ? 'selected' : ''}>Cardiology</option>
                                <option value="Neurology" ${doctor.specialization == 'Neurology' ? 'selected' : ''}>Neurology</option>
                                <option value="Pediatrics" ${doctor.specialization == 'Pediatrics' ? 'selected' : ''}>Pediatrics</option>
                                <option value="Orthopedics" ${doctor.specialization == 'Orthopedics' ? 'selected' : ''}>Orthopedics</option>
                                <option value="Dermatology" ${doctor.specialization == 'Dermatology' ? 'selected' : ''}>Dermatology</option>
                                <option value="Radiology" ${doctor.specialization == 'Radiology' ? 'selected' : ''}>Radiology</option>
                                <option value="Emergency" ${doctor.specialization == 'Emergency' ? 'selected' : ''}>Emergency</option>
                            </select>
                        </div>
                        
                        <div class="mt-3">
                            <button type="submit" class="btn btn-primary">
                                <i class="fas fa-save me-2"></i> Update Profile
                            </button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
        
        <!-- Change Password Card -->
        <div class="col-md-6 mb-4">
            <div class="card">
                <div class="card-header bg-warning text-dark">
                    <h5 class="mb-0"><i class="fas fa-lock me-2"></i> Change Password</h5>
                </div>
                <div class="card-body">
                    <form action="${pageContext.request.contextPath}/doctor/profile" method="post">
                        <input type="hidden" name="mode" value="changePassword">
                        
                        <div class="mb-3">
                            <label class="form-label">Old Password</label>
                            <input type="password" name="oldPassword" class="form-control" required>
                        </div>
                        
                        <div class="mb-3">
                            <label class="form-label">New Password</label>
                            <input type="password" name="newPassword" class="form-control" required>
                        </div>
                        
                        <div class="mb-3">
                            <label class="form-label">Confirm New Password</label>
                            <input type="password" name="confirmPassword" class="form-control" required>
                        </div>
                        
                        <div class="mt-3">
                            <button type="submit" class="btn btn-warning">
                                <i class="fas fa-key me-2"></i> Change Password
                            </button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
    
    <!-- Doctor Info Card -->
    <div class="row">
        <div class="col-md-12">
            <div class="card">
                <div class="card-header bg-secondary text-white">
                    <h5 class="mb-0"><i class="fas fa-stethoscope me-2"></i> Doctor Information</h5>
                </div>
                <div class="card-body">
                    <div class="row">
                        <div class="col-md-4">
                            <strong>Doctor ID:</strong> ${doctor.id}
                        </div>
                        <div class="col-md-4">
                            <strong>User ID:</strong> ${doctor.userId}
                        </div>
                        <div class="col-md-4">
                            <strong>Status:</strong> 
                            <span class="badge bg-success">Active</span>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>