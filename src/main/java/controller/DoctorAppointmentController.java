package controller;

import java.io.IOException;
import java.util.List;
import dao.AppointmentDAO;
import dao.DoctorDAO;
import entity.Appointment;
import entity.Doctor;
import entity.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/doctor/my-appointments")
public class DoctorAppointmentController extends HttpServlet {
    
    private final AppointmentDAO aptDAO = new AppointmentDAO();
    private final DoctorDAO docDAO = new DoctorDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        
        HttpSession session = req.getSession(false);
        if(session == null || session.getAttribute("user") == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }
        
        User user = (User) session.getAttribute("user");
        
        if(!"DOCTOR".equals(user.getRole())) {
            resp.sendRedirect(req.getContextPath() + "/home");
            return;
        }
        
        Doctor doc = docDAO.findByUserId(user.getId());
        session.setAttribute("doctor", doc);
        
        String mode = req.getParameter("mode");
        if(mode == null) mode = "list";
        
        switch(mode) {
            case "list":
                showAppointments(req, resp, doc);
                break;
            case "accept":
                acceptAppointment(req, resp);
                break;
            case "cancel":
                cancelAppointment(req, resp);
                break;
            default:
                showAppointments(req, resp, doc);
                break;
        }
    }
    
    // show all appointments for this doctor
    private void showAppointments(HttpServletRequest req, HttpServletResponse resp, Doctor doc)
            throws ServletException, IOException {
        
        String search = req.getParameter("search");
        List<Appointment> appointments;
        
        if(search != null && !search.trim().isEmpty()) {
            // fuzzy search by patient name
            appointments = aptDAO.searchByPatientName(doc.getId(), search);
            req.setAttribute("searchKeyword", search);
        } else {
            appointments = aptDAO.findByDoctorId(doc.getId());
        }
        
        req.setAttribute("appointments", appointments);
        req.setAttribute("pageTitle", "My Appointments");
        req.setAttribute("pageContent", "doctor/my-appointments.jsp");
        req.getRequestDispatcher("/doctor-layout.jsp").forward(req, resp);
    }
    
    private void acceptAppointment(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {
        
        String idParam = req.getParameter("id");
        if(idParam != null && !idParam.isEmpty()) {
            Long aptId = Long.parseLong(idParam);
            boolean ok = aptDAO.updateStatus(aptId, "CONFIRMED");
            
            if(ok) {
                req.getSession().setAttribute("successMsg", "appointment is accepted");
            } else {
                req.getSession().setAttribute("errorMsg", "failed to accept");
            }
        }
        resp.sendRedirect(req.getContextPath() + "/doctor/my-appointments");
    }
    
    // cancel appointment
    private void cancelAppointment(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {
        
        String idParam = req.getParameter("id");
        if(idParam != null && !idParam.isEmpty()) {
            Long aptId = Long.parseLong(idParam);
            boolean ok = aptDAO.updateStatus(aptId, "CANCELLED");
            
            if(ok) {
                req.getSession().setAttribute("successMsg", "appointment is cancel");
            } else {
                req.getSession().setAttribute("errorMsg", "fail to cancel");
            }
        }
        resp.sendRedirect(req.getContextPath() + "/doctor/my-appointments");
    }
    
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        doGet(req, resp);
    }
}