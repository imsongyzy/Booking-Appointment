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

@WebServlet("/patient/my-appointments")
public class PatientMyAppointmentsController extends HttpServlet {
    
    private final AppointmentDAO appointmentDAO = new AppointmentDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        
        String mode = req.getParameter("mode");
        if(mode == null) mode = "LIST";
        
        switch(mode) {
            case "LIST":
                showAppointments(req, resp);
                break;
            case "CANCEL":
                cancelAppointment(req, resp);
                break;
            default:
                showAppointments(req, resp);
                break;
        }
    }
    
    // ============ Show Appointments List ============
    private void showAppointments(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        
        HttpSession session = req.getSession(false);
        if(session == null || session.getAttribute("user") == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }
        
        User user = (User) session.getAttribute("user");
        List<Appointment> appointments = appointmentDAO.findByPatientId(user.getId());
        
        req.setAttribute("appointments", appointments);
        req.setAttribute("pageTitle", "My Appointments");
        req.setAttribute("pageContent", "user/my-appointments.jsp");
        req.getRequestDispatcher("/layout.jsp").forward(req, resp);
    }
    
    // ============ Cancel Appointment ============
    private void cancelAppointment(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        
        Long id = Long.parseLong(req.getParameter("id"));
        boolean updated = appointmentDAO.updateStatus(id, "CANCELLED");
        
        if(updated) {
            req.getSession().setAttribute("successMessage", "appointment cancel is successfully!");
        } else {
            req.getSession().setAttribute("errorMessage", "fail to cancel appointment!");
        }
        
        resp.sendRedirect(req.getContextPath() + "/patient/my-appointments");
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        doGet(req, resp);
    }
}