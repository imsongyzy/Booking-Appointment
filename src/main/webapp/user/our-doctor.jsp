<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<div class="container py-4">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h2><i class="fas fa-user-md me-2"></i> Our Doctors</h2>
        <a href="${pageContext.request.contextPath}/patient/dashboard" class="btn btn-secondary">
            <i class="fas fa-arrow-left me-2"></i> Back
        </a>
    </div>
    
    <div class="card">
        <div class="card-body p-0">
            <div class="table-responsive">
                <table class="table table-hover mb-0">
                    <thead class="table-dark">
                        <tr>
                            <th>ID</th>
                            <th>Name</th>
                            <th>Specialization</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:choose>
                            <c:when test="${empty doctors}">
                                <tr>
                                    <td colspan="4" class="text-center py-4">
                                        No doctors found.
                                </tr>
                            </c:when>
                            <c:otherwise>
                                <c:forEach items="${doctors}" var="doctor">
                                    <tr>
                                        <td>${doctor.id}</td>
                                        <td>Dr. ${doctor.name}</td>
                                        <td>${doctor.specialization}</td>
                                        <td>
                                            <a href="${pageContext.request.contextPath}/patient/book-appointment?doctorId=${doctor.id}" 
                                               class="btn btn-sm btn-primary">
                                                Book Appointment
                                            </a>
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
</div>