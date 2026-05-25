package controller;

import java.io.IOException;
import java.util.List;
import dao.AppointmentDAO;
import entity.Appointment;
import entity.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/patient/dashboard")
public class PatientDashboardController extends HttpServlet {
    
    private final AppointmentDAO appointmentDAO = new AppointmentDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        
        HttpSession session = req.getSession(false);
        if(session == null || session.getAttribute("user") == null) {
		    resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }
        
        User user = (User) session.getAttribute("user");
        if (!"PATIENT".equals(user.getRole())) {
            resp.sendRedirect(req.getContextPath() + "/home");
            return;
        }
        

        List<Appointment> myAppointments = appointmentDAO.findByPatientId(user.getId());
        
        List<Appointment> upcomingAppointments = appointmentDAO.findUpcomingByPatientId(user.getId());
        
        req.setAttribute("myAppointments", myAppointments);
        req.setAttribute("upcomingAppointments", upcomingAppointments);
        req.setAttribute("pageTitle", "My Dashboard");
        req.setAttribute("pageContent", "user/dashboard.jsp");
        req.getRequestDispatcher("/layout.jsp").forward(req, resp);
    }
}