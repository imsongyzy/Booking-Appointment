package controller;

import java.io.IOException;
import java.time.LocalDate;
import java.util.List;
import dao.AppointmentDAO;
import dao.DoctorDAO;
import dao.PatientDAO;
import entity.Appointment;
import entity.Doctor;
import entity.Patient;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/admin/appointment")
public class AdminAppointmentController extends HttpServlet {
    
    private final AppointmentDAO appointmentDAO = new AppointmentDAO();
    private final PatientDAO patientDAO = new PatientDAO();
    private final DoctorDAO doctorDAO = new DoctorDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        
        HttpSession session = req.getSession(false);
        if(session == null || session.getAttribute("adminUser") == null) {
            resp.sendRedirect(req.getContextPath() + "/admin/login");
            return;
        }
        
        String mode = req.getParameter("mode");
        if (mode==null) {
        	mode="";
        }
        
        switch(mode) {
            case "list":
                listAppointment(req, resp);
                break;
            case "updateStatus":
                updateStatus(req, resp);
                break;
            default:
                listAppointment(req, resp);
                break;
        }
    }
    
    private void listAppointment(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        
        String filterDate = req.getParameter("filterDate");
        String filterStatus = req.getParameter("filterStatus");
        List<Appointment> appointments;
        
        if(filterDate != null && !filterDate.isEmpty()) {
            LocalDate date = LocalDate.parse(filterDate);
            appointments = appointmentDAO.findByDate(date);
            req.setAttribute("filterDate", filterDate);
        } else if(filterStatus != null && !filterStatus.isEmpty()) {
            appointments = appointmentDAO.findByStatus(filterStatus);
            req.setAttribute("filterStatus", filterStatus);
        } else {
            appointments = appointmentDAO.findAll();
        }
        
        req.setAttribute("appointments", appointments);
        req.setAttribute("pageTitle", "Manage Appointments");
        req.setAttribute("pageContent", "admin/appointment-list.jsp");
        req.getRequestDispatcher("/admin-layout.jsp").forward(req, resp);
    }
    
    private void updateStatus(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        
        Long id = Long.parseLong(req.getParameter("id"));
        String status = req.getParameter("status");
        
        boolean updated = appointmentDAO.updateStatus(id, status);
        
        if(updated) {
            req.getSession().setAttribute("successMessage", "appointment status is updated to " + status);
        } else {
            req.getSession().setAttribute("errorMessage", "Fai to update status bro");
        }
        
        resp.sendRedirect(req.getContextPath() + "/admin/appointment?action=List");
    }

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		// TODO Auto-generated method stub
		super.doGet(req, resp);
	}
    
    
}