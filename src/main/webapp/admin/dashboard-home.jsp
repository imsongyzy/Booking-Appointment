<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!-- Chart.js CDN -->
<script src="https://cdn.jsdelivr.net/npm/chart.js@4.4.0/dist/chart.umd.min.js"></script>

<div class="container-fluid">
    <!-- Page Title -->
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h2><i class="fas fa-tachometer-alt me-2"></i> Dashboard</h2>
        <div class="text-muted">
            Welcome back, <strong>${sessionScope.adminUser.name}</strong>
        </div>
    </div>
    
    <!-- Stats Cards Row -->
    <div class="row mb-4">
        <div class="col-md-3 mb-3">
            <div class="card bg-primary text-white">
                <div class="card-body">
                    <div class="d-flex justify-content-between align-items-center">
                        <div>
                            <h6 class="mb-0">Total Doctors</h6>
                            <h2 class="mb-0 mt-2">${totalDoctors}</h2>
                        </div>
                        <i class="fas fa-user-md fa-3x opacity-50"></i>
                    </div>
                </div>
            </div>
        </div>
        <div class="col-md-3 mb-3">
            <div class="card bg-success text-white">
                <div class="card-body">
                    <div class="d-flex justify-content-between align-items-center">
                        <div>
                            <h6 class="mb-0">Total Patients</h6>
                            <h2 class="mb-0 mt-2">${totalPatients}</h2>
                        </div>
                        <i class="fas fa-users fa-3x opacity-50"></i>
                    </div>
                </div>
            </div>
        </div>
        <div class="col-md-3 mb-3">
            <div class="card bg-info text-white">
                <div class="card-body">
                    <div class="d-flex justify-content-between align-items-center">
                        <div>
                            <h6 class="mb-0">Today's Appointments</h6>
                            <h2 class="mb-0 mt-2">${todayAppointments}</h2>
                        </div>
                        <i class="fas fa-calendar-day fa-3x opacity-50"></i>
                    </div>
                </div>
            </div>
        </div>
        <div class="col-md-3 mb-3">
            <div class="card bg-warning text-white">
                <div class="card-body">
                    <div class="d-flex justify-content-between align-items-center">
                        <div>
                            <h6 class="mb-0">Departments</h6>
                            <h2 class="mb-0 mt-2">${totalDepartments}</h2>
                        </div>
                        <i class="fas fa-building fa-3x opacity-50"></i>
                    </div>
                </div>
            </div>
        </div>
    </div>
    
    <!-- Charts Row -->
    <div class="row">
        <div class="col-md-6 mb-4">
            <div class="card h-100">
                <div class="card-header bg-white">
                    <h5 class="mb-0"><i class="fas fa-chart-pie me-2 text-primary"></i> Appointments by Status</h5>
                </div>
                <div class="card-body">
                    <canvas id="statusPieChart" style="max-height: 300px; width: 100%;"></canvas>
                </div>
            </div>
        </div>
        <div class="col-md-6 mb-4">
            <div class="card h-100">
                <div class="card-header bg-white">
                    <h5 class="mb-0"><i class="fas fa-chart-line me-2 text-primary"></i> Weekly Appointments</h5>
                </div>
                <div class="card-body">
                    <canvas id="weeklyLineChart" style="max-height: 300px; width: 100%;"></canvas>
                </div>
            </div>
        </div>
    </div>
    
    <!-- Recent Appointments Table -->
    <div class="row">
        <div class="col-12">
            <div class="card">
                <div class="card-header bg-white">
                    <h5 class="mb-0"><i class="fas fa-clock me-2 text-primary"></i> Recent Appointments</h5>
                </div>
                <div class="card-body p-0">
                    <div style="overflow-x: auto;">
                        <table class="table table-hover mb-0" style="min-width: 500px;">
                            <thead class="table-light">
                                <tr>
                                    <th>Patient</th>
                                    <th>Doctor</th>
                                    <th>Date</th>
                                    <th>Time</th>
                                    <th>Status</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:choose>
                                    <c:when test="${empty recentAppointments}">
                                        <tr>
                                            <td colspan="5" class="text-center py-3">
                                                <i class="fas fa-info-circle me-2"></i> No recent appointments
                                            侧
                                        </tr>
                                    </c:when>
                                    <c:otherwise>
                                        <c:forEach items="${recentAppointments}" var="app">
                                            <tr>
                                                <td>
                                                    <i class="fas fa-user-circle me-2 text-primary"></i>
                                                    ${app.patientName}
                                                </td>
                                                <td>
                                                    <i class="fas fa-user-md me-2 text-info"></i>
                                                    Dr. ${app.doctorName}
                                                </td>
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
    </div>
</div>

<script>
    // Pie Chart - Appointments by Status
    const pieCtx = document.getElementById('statusPieChart').getContext('2d');
    new Chart(pieCtx, {
        type: 'pie',
        data: {
            labels: ['PENDING', 'CONFIRMED', 'CANCELLED', 'COMPLETED'],
            datasets: [{
                data: [${pendingCount}, ${confirmedCount}, ${cancelledCount}, ${completedCount}],
                backgroundColor: ['#ffc107', '#28a745', '#dc3545', '#17a2b8'],
                borderWidth: 0
            }]
        },
        options: {
            responsive: true,
            maintainAspectRatio: true,
            plugins: {
                legend: { position: 'bottom' }
            }
        }
    });
    
    // Line Chart - Weekly Appointments
    const weekDays = [];
    const weekCounts = [];
    
    <c:forEach var="i" begin="0" end="6">
        weekDays.push('${weekDays[i]}');
        weekCounts.push(${weeklyCounts[i]});
    </c:forEach>
    
    const lineCtx = document.getElementById('weeklyLineChart').getContext('2d');
    new Chart(lineCtx, {
        type: 'line',
        data: {
            labels: weekDays,
            datasets: [{
                label: 'Appointments',
                data: weekCounts,
                borderColor: '#4facfe',
                backgroundColor: 'rgba(79, 172, 254, 0.1)',
                borderWidth: 2,
                fill: true,
                tension: 0.4,
                pointBackgroundColor: '#4facfe',
                pointBorderColor: '#fff',
                pointRadius: 5,
                pointHoverRadius: 7
            }]
        },
        options: {
            responsive: true,
            maintainAspectRatio: true,
            plugins: {
                legend: { position: 'top' }
            },
            scales: {
                y: { 
                    beginAtZero: true, 
                    ticks: { stepSize: 1 },
                    title: { display: true, text: 'Number of Appointments' }
                },
                x: { title: { display: true, text: 'Day of Week' } }
            }
        }
    });
</script>