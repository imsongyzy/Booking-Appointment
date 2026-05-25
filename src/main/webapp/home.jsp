<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!-- Hero Section -->
<section class="hero-section">
    <div class="container">
        <div class="text-center" data-aos="fade-down">
            <h1 style="font-size: 48px; font-weight: 700;">WELCOME TO MEDILAB</h1>
            <p style="font-size: 18px; margin-top: 20px;">Quality healthcare services with modern facilities and expert doctors</p>
        </div>
        <div class="row mt-5">
            <div class="col-lg-4" data-aos="zoom-out">
                <div class="why-box">
                    <h3>Why Choose Medilab?</h3>
                    <p>Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.</p>
                </div>
            </div>
            <div class="col-lg-8">
                <div class="row">
                    <div class="col-md-4"><div class="icon-box"><i class="bi bi-clipboard-data"></i><h4 style="color:black">Quality Care</h4><p style="color:black">Best medical services</p></div></div>
                    <div class="col-md-4"><div class="icon-box"><i class="bi bi-gem"></i><h4 style="color:black">Expert Doctors</h4><p style="color:black">Specialized professionals</p></div></div>
                    <div class="col-md-4"><div class="icon-box"><i class="bi bi-inboxes"></i><h4 style="color:black">Modern Equipment</h4><p style="color:black">Latest technology</p></div></div>
                </div>
            </div>
        </div>
    </div>
</section>

<!-- About Section -->
<section style="padding: 80px 0;" id="about">
    <div class="container">
        <div class="row">
            <div class="col-lg-6">
                <img src="${pageContext.request.contextPath}/image/about_us.jpg" class="img-fluid rounded" alt="Hospital">
            </div>
            <div class="col-lg-6">
                <h2>About Us</h2>
                <p>We are committed to providing the best healthcare services with compassion and excellence.</p>
                <ul class="list-unstyled">
                    <li class="mb-3">✓ 24/7 Emergency Services</li>
                    <li class="mb-3">✓ State-of-the-art Equipment</li>
                    <li class="mb-3">✓ Experienced Medical Staff</li>
                </ul>
            </div>
        </div>
    </div>
</section>

<!-- Stats Section -->
<section class="stats-section">
    <div class="container">
        <div class="row text-center">
            <div class="col-lg-3 col-md-6"><i class="fa-solid fa-user-doctor" style="font-size: 48px;"></i><h2 style="font-size: 36px;">${totalDoctor }</h2><p>Doctors</p></div>
            <div class="col-lg-3 col-md-6"><i class="fa-regular fa-hospital" style="font-size: 48px;"></i><h2 style="font-size: 36px;">${totalDepartment }</h2><p>Departments</p></div>
            <div class="col-lg-3 col-md-6"><i class="fas fa-flask" style="font-size: 48px;"></i><h2 style="font-size: 36px;">12</h2><p>Labs</p></div>
            <div class="col-lg-3 col-md-6"><i class="fas fa-award" style="font-size: 48px;"></i><h2 style="font-size: 36px;">150</h2><p>Awards</p></div>
        </div>
    </div>
</section>

<!-- Services Section -->
<section id="services" style="padding: 80px 0;">
    <div class="container">
        <div class="text-center mb-5"><h2>Our Services</h2><p>Comprehensive healthcare services</p></div>
        <div class="row">
            <div class="col-lg-4 col-md-6 mb-4"><div class="service-card"><i class="fas fa-heartbeat"></i><h3>Cardiology</h3><p>Expert heart care</p></div></div>
            <div class="col-lg-4 col-md-6 mb-4"><div class="service-card"><i class="fas fa-pills"></i><h3>Pharmacy</h3><p>24/7 medicine</p></div></div>
            <div class="col-lg-4 col-md-6 mb-4"><div class="service-card"><i class="fas fa-hospital-user"></i><h3>Emergency</h3><p>24/7 emergency</p></div></div>
            <div class="col-lg-4 col-md-6 mb-4"><div class="service-card"><i class="fas fa-dna"></i><h3>Lab Tests</h3><p>Accurate results</p></div></div>
            <div class="col-lg-4 col-md-6 mb-4"><div class="service-card"><i class="fas fa-wheelchair"></i><h3>Ambulance</h3><p>Fast response</p></div></div>
            <div class="col-lg-4 col-md-6 mb-4"><div class="service-card"><i class="fas fa-notes-medical"></i><h3>Checkup</h3><p>Health packages</p></div></div>
        </div>
    </div>
</section>

<!-- Departments Section -->
<section id="departments" style="background: #f8f9fa; padding: 80px 0;">
    <div class="container">
        <div class="text-center mb-5"><h2>Our Departments</h2><p>Specialized departments for comprehensive care</p></div>
        <div class="row">
            <div class="col-lg-6 mb-4">
                <div class="dept-card">
                    <img src="${pageContext.request.contextPath}/image/cardio.jpg">
                    <div class="dept-info p-3"><h3>Cardiology</h3><p>Comprehensive heart care including diagnosis and treatment.</p></div>
                </div>
            </div>
            <div class="col-lg-6 mb-4">
                <div class="dept-card">
                    <img src="https://images.unsplash.com/photo-1581091226033-d5c48150dbaa?w=600&h=300&fit=crop">
                    <div class="dept-info p-3"><h3>Neurology</h3><p>Brain, spine, and nervous system disorders.</p></div>
                </div>
            </div>
            <div class="col-lg-6 mb-4">
                <div class="dept-card">
                    <img src="https://images.unsplash.com/photo-1584515933487-779824d29309?w=600&h=300&fit=crop">
                    <div class="dept-info p-3"><h3>Pediatrics</h3><p>Child-friendly healthcare for all ages.</p></div>
                </div>
            </div>
            <div class="col-lg-6 mb-4">
                <div class="dept-card">
                    <img src="${pageContext.request.contextPath}/image/bone.jpg">
                    <div class="dept-info p-3"><h3>Orthopedics</h3><p>Bone, joint, and muscle conditions.</p></div>
                </div>
            </div>
        </div>
    </div>
</section>

<!-- Doctors Section -->
<!-- Doctors Section -->
<section id="doctors" style="padding: 80px 0;">
    <div class="container">
        <div class="text-center mb-5">
            <h2>Our Doctors</h2>
            <p>Meet our experienced medical team</p>
        </div>
        <div class="row">
            <c:choose>
                <c:when test="${empty doctors}">
                    <div class="col-12">
                        <div class="alert alert-info text-center">
                            No doctors found.
                        </div>
                    </div>
                </c:when>
                <c:otherwise>
                    <c:forEach items="${doctors}" var="doc" varStatus="status">
                        <div class="col-lg-3 col-md-6 mb-4">
                            <div class="doctor-card">
                            	<c:choose>
                            		<c:when test="${doc.id != null}">
                            			<img src="${pageContext.request.contextPath}/image/doctor_${doc.id}.jpg" 
                                     class="img-fluid" 
                                     alt="Dr. ${doc.name}"
                                     style="width: 100%; height: 250px; object-fit: cover;" onerror="this.src='${pageContext.request.contextPath}/image/default.png'">
                            		</c:when>
                            		<c:otherwise>
                            			<img src="${pageContext.request.contextPath}/image/default.jpg" 
                                     class="img-fluid" 
                                     alt="Dr. ${doc.name}"
                                     style="width: 100%; height: 250px; object-fit: cover;">
                            		</c:otherwise>
                            	</c:choose>
                                
                                <div class="doctor-info p-3">
                                    <h4>Dr. ${doc.name}</h4>
                                    <span>${doc.specialization}</span>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
</section>

<!-- Contact Section -->
<section id="contact" style="background: #f8f9fa; padding: 80px 0;">
    <div class="container">
        <div class="text-center mb-5"><h2>Contact Us</h2><p>Get in touch with us for appointments and inquiries</p></div>
        <div class="row">
            <div class="col-lg-4 mb-4">
                <div class="text-center p-4 bg-white rounded shadow">
                    <i class="bi bi-geo-alt fs-1 text-primary"></i>
                    <h4>Location</h4>
                    <p>Myanmar,Yangon, Bahan</p>
                </div>
            </div>
            <div class="col-lg-4 mb-4">
                <div class="text-center p-4 bg-white rounded shadow">
                    <i class="bi bi-telephone fs-1 text-primary"></i>
                    <h4>Call Us</h4>
                    <p>+95 9940560986</p>
                </div>
            </div>
            <div class="col-lg-4 mb-4">
                <div class="text-center p-4 bg-white rounded shadow">
                    <i class="bi bi-envelope fs-1 text-primary"></i>
                    <h4>Email</h4>
                    <p>songdawson@gmail.com</p>
                </div>
            </div>
        </div>
    </div>
</section>