<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<div class="container">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h2><i class="fas fa-user-edit me-2"></i> Edit Patient</h2>
        <a href="${pageContext.request.contextPath}/admin/patient?action=list" class="btn btn-secondary">
            <i class="fas fa-arrow-left me-2"></i> Back to List
        </a>
    </div>
    
    <div class="card">
        <div class="card-header bg-warning text-dark">
            <h5 class="mb-0"><i class="fas fa-edit me-2"></i> Edit Patient Information</h5>
        </div>
        <div class="card-body">
            <form action="${pageContext.request.contextPath}/admin/patient" method="post">
                <input type="hidden" name="action" value="edit">
                <input type="hidden" name="id" value="${patient.id}">
                
                <div class="row">
                    <div class="col-md-6 mb-3">
                        <label class="form-label">Full Name <span class="text-danger">*</span></label>
                        <input type="text" name="name" class="form-control" value="${patient.name}" required>
                    </div>
                    <div class="col-md-6 mb-3">
                        <label class="form-label">Email</label>
                        <input type="email" name="email" class="form-control" value="${patient.email}">
                    </div>
                </div>
                
                <div class="row">
                    <div class="col-md-3 mb-3">
                        <label class="form-label">Gender <span class="text-danger">*</span></label>
                        <select name="gender" class="form-select" required>
                            <option value="Male" ${patient.gender == 'Male' ? 'selected' : ''}>Male</option>
                            <option value="Female" ${patient.gender == 'Female' ? 'selected' : ''}>Female</option>
                            <option value="Other" ${patient.gender == 'Other' ? 'selected' : ''}>Other</option>
                        </select>
                    </div>
                    <div class="col-md-3 mb-3">
                        <label class="form-label">Age <span class="text-danger">*</span></label>
                        <input type="number" name="age" class="form-control" value="${patient.age}" min="0" max="150" required>
                    </div>
                    <div class="col-md-3 mb-3">
                        <label class="form-label">Blood Group</label>
                        <select name="bloodGroup" class="form-select">
                            <option value="">-- Select --</option>
                            <option value="A+" ${patient.bloodGroup == 'A+' ? 'selected' : ''}>A+</option>
                            <option value="A-" ${patient.bloodGroup == 'A-' ? 'selected' : ''}>A-</option>
                            <option value="B+" ${patient.bloodGroup == 'B+' ? 'selected' : ''}>B+</option>
                            <option value="B-" ${patient.bloodGroup == 'B-' ? 'selected' : ''}>B-</option>
                            <option value="O+" ${patient.bloodGroup == 'O+' ? 'selected' : ''}>O+</option>
                            <option value="O-" ${patient.bloodGroup == 'O-' ? 'selected' : ''}>O-</option>
                            <option value="AB+" ${patient.bloodGroup == 'AB+' ? 'selected' : ''}>AB+</option>
                            <option value="AB-" ${patient.bloodGroup == 'AB-' ? 'selected' : ''}>AB-</option>
                        </select>
                    </div>
                    <div class="col-md-3 mb-3">
                        <label class="form-label">Date of Birth</label>
                        <input type="date" name="dob" class="form-control" value="${patient.dob}">
                    </div>
                </div>
                
                <div class="row">
                    <div class="col-md-6 mb-3">
                        <label class="form-label">Phone Number <span class="text-danger">*</span></label>
                        <input type="tel" name="phone" class="form-control" value="${patient.phone}" required>
                    </div>
                    <div class="col-md-6 mb-3">
                        <label class="form-label">Address</label>
                        <input type="text" name="address" class="form-control" value="${patient.address}">
                    </div>
                </div>
                
                <div class="alert alert-info mt-3">
                    <i class="fas fa-calendar-alt me-2"></i>
                    Registration Date: <strong>${patient.registrationDate}</strong> (Cannot be changed)
                </div>
                
                <div class="mt-4">
                    <button type="submit" class="btn btn-primary">
                        <i class="fas fa-save me-2"></i> Update Patient
                    </button>
                    <a href="${pageContext.request.contextPath}/admin/patient?action=list" class="btn btn-secondary ms-2">
                        <i class="fas fa-times me-2"></i> Cancel
                    </a>
                </div>
            </form>
        </div>
    </div>
</div>