<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<div class="container py-4">
    <div class="row justify-content-center">
        <div class="col-md-8">
            <div class="card">
                <div class="card-header bg-warning text-dark">
                    <h4 class="mb-0"><i class="fas fa-edit me-2"></i> Edit Doctor</h4>
                </div>
                <div class="card-body">
                    <form action="${pageContext.request.contextPath}/admin/doctor" method="post">
                        <input type="hidden" name="action" value="edit">
                        <input type="hidden" name="id" value="${doctor.id}">
                        
                        <div class="mb-3">
                            <label class="form-label">Full Name</label>
                            <input type="text" name="name" class="form-control" value="${doctor.name}" required>
                        </div>
                        
                        <div class="mb-3">
                            <label class="form-label">Specialization</label>
                            <select name="specialization" class="form-select" required>
                                <option value="Cardiology" ${doctor.specialization == 'Cardiology' ? 'selected' : ''}>Cardiology</option>
                                <option value="Neurology" ${doctor.specialization == 'Neurology' ? 'selected' : ''}>Neurology</option>
                                <option value="Pediatrics" ${doctor.specialization == 'Pediatrics' ? 'selected' : ''}>Pediatrics</option>
                                <option value="Orthopedics" ${doctor.specialization == 'Orthopedics' ? 'selected' : ''}>Orthopedics</option>
                                <option value="Radiology" ${doctor.specialization == 'Radiology' ? 'selected' : ''}>Radiology</option>
                                <option value="Emergency Medicine" ${doctor.specialization == 'Emergency Medicine' ? 'selected' : ''}>Emergency Medicine</option>
                                <option value="Dermatology" ${doctor.specialization == 'Dermatology' ? 'selected' : ''}>Dermatology</option>
                                <option value="Psychiatry" ${doctor.specialization == 'Psychiatry' ? 'selected' : ''}>Psychiatry</option>
                            </select>
                        </div>
                        
                        <div class="mb-3">
                            <label class="form-label">Department ID</label>
                            <input type="number" name="departmentId" class="form-control" value="${doctor.departmentId}" required>
                        </div>
                        
                        <div class="alert alert-info">
                            <small>
                                <i class="fas fa-info-circle me-1"></i>
                                User ID: ${doctor.userId} (Cannot be changed)
                            </small>
                        </div>
                        
                        <div class="d-flex justify-content-between">
                            <a href="${pageContext.request.contextPath}/admin/doctor?action=list" class="btn btn-secondary">
                                <i class="fas fa-arrow-left me-2"></i> Back
                            </a>
                            <button type="submit" class="btn btn-primary">
                                <i class="fas fa-save me-2"></i> Update Doctor
                            </button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>