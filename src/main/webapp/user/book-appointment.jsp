<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<div class="container py-4">
    <div class="row justify-content-center">
        <div class="col-md-8">
            <div class="card shadow">
                <div class="card-header bg-primary text-white">
                    <h4 class="mb-0"><i class="fas fa-calendar-plus me-2"></i> Book Appointment</h4>
                </div>
                <div class="card-body">
                    
                    <c:if test="${not empty sessionScope.successMessage}">
                        <div class="alert alert-success">${sessionScope.successMessage}</div>
                        <c:remove var="successMessage" scope="session" />
                    </c:if>
                    
                    <c:if test="${not empty sessionScope.errorMessage}">
                        <div class="alert alert-danger">${sessionScope.errorMessage}</div>
                        <c:remove var="errorMessage" scope="session" />
                    </c:if>
                    
                    <form action="${pageContext.request.contextPath}/patient/book-appointment" method="post">
                        <input type="hidden" name="mode" value="BOOK">
                        
                        <div class="mb-3">
                            <label class="form-label">Select Doctor</label>
                            <select name="doctorId" class="form-select" required>
                                <option value="">-- Select Doctor --</option>
                                <c:forEach items="${doctors}" var="doctor">
                                    <option value="${doctor.id}" ${selectedDoctorId == doctor.id ? 'selected' : ''}>
                                        Dr. ${doctor.name} - ${doctor.specialization}
                                    </option>
                                    
                                </c:forEach>
                            </select>
                            <!-- doctor id thi foh yr atwt -->
								<div class="alert alert-info">
								    Selected Doctor ID: ${selectedDoctorId}
								</div>
                        </div>
                        
                        <div class="mb-3">
                            <label class="form-label">Date</label>
                            <input type="date" name="date" class="form-control" 
                                   min="<%= java.time.LocalDate.now() %>" required>
                        </div>
                        
                        <div class="mb-3">
                            <label class="form-label">Time</label>
                            <select name="time" class="form-select" required>
                                <option value="">-- Select Time --</option>
                                <option value="09:00">09:00 AM</option>
                                <option value="10:00">10:00 AM</option>
                                <option value="11:00">11:00 AM</option>
                                <option value="14:00">02:00 PM</option>
                                <option value="15:00">03:00 PM</option>
                                <option value="16:00">04:00 PM</option>
                            </select>
                        </div>
                        
                        <div class="d-flex justify-content-between">
                            <a href="${pageContext.request.contextPath}/patient/doctors" class="btn btn-secondary">
                                Back to Doctors
                            </a>
                            <button type="submit" class="btn btn-primary">
                                Book Appointment
                            </button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>