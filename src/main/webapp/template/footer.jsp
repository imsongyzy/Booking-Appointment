<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<footer class="footer">
    <div class="container">
        <div class="row">
            <div class="col-lg-4 mb-4">
                <h4>MediLab</h4>
                <p>Myanmar Yangon Bahan</p>
                <p><strong>Phone:</strong> +95 9940560986<br>
                <strong>Email:</strong> songdawson@gmail.com</p>
            </div>
            <div class="col-lg-2 mb-4">
                <h5>Quick Links</h5>
                <ul>
                    <li><a href="${pageContext.request.contextPath}/home">Home</a></li>
                    <li><a href="#about">About</a></li>
                    <li><a href="#services">Services</a></li>
                    <li><a href="#contact">Contact</a></li>
                </ul>
            </div>
            <div class="col-lg-2 mb-4">
                <h5>Services</h5>
                <ul>
                    <li><a href="#">Emergency</a></li>
                    <li><a href="#">Outpatient</a></li>
                    <li><a href="#">Pharmacy</a></li>
                    <li><a href="#">Lab Tests</a></li>
                </ul>
            </div>
            <div class="col-lg-4 mb-4">
                <h5>Working Hours</h5>
                <ul>
                    <li>Mon-Fri: 9:00 AM - 9:00 PM</li>
                    <li>Saturday: 9:00 AM - 5:00 PM</li>
                    <li>Sunday: Emergency Only</li>
                    <li>Ambulance: 999</li>
                </ul>
            </div>
        </div>
        <div class="copyright">
            <p>© Develop by Song Dagon</p>
        </div>
    </div>
</footer>

<!-- Scripts -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script src="https://unpkg.com/aos@2.3.1/dist/aos.js"></script>
<script>
    AOS.init({ duration: 1000, once: true });
</script>