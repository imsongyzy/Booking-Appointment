<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<div class="container py-4">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h2><i class="fas fa-calendar-check me-2"></i> My Appointments</h2>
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
                            <th>Date</th>
                            <th>Time</th>
                            <th>Doctor</th>
                            <th>Specialization</th>
                            <th>Status</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:choose>
                            <c:when test="${empty appointments}">
                                <tr>
                                    <td colspan="6" class="text-center py-4">
                                        No appointments found.
                                    侧
                                </tr>
                            </c:when>
                            <c:otherwise>
                                <c:forEach items="${appointments}" var="app">
                                    <tr>
                                        <td>${app.date}</td>
                                        <td>${app.time}</td>
                                        <td>Dr. ${app.doctorName}</td>
                                        <td>${app.specialization}</td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${app.status == 'PENDING'}">
                                                    <span class="badge bg-warning">PENDING</span>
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
                                                <a href="${pageContext.request.contextPath}/patient/my-appointments?mode=CANCEL&id=${app.id}" 
                                                   class="btn btn-sm btn-danger"
                                                   onclick="return confirm('Cancel this appointment?')">
                                                    Cancel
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
</div>