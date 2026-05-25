package controller;

import java.io.IOException;
import java.time.LocalDate;
import java.time.LocalTime;
import java.util.List;
import dao.AppointmentDAO;
import dao.DoctorDAO;
import entity.Appointment;
import entity.User;
import entity.Doctor;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/patient/book-appointment")
public class PatientAppointmentController extends HttpServlet {
    
    private final DoctorDAO doctorDAO = new DoctorDAO();
    private final AppointmentDAO appointmentDAO = new AppointmentDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        
        String mode = req.getParameter("mode");
        System.out.println("Here is the mode : "+mode);
        
        if(mode == null) {
        	mode = "FORM";
        }
        
        switch(mode) {
            case "FORM":
                showBookingForm(req, resp);
                break;
            case "BOOK":
                bookAppointment(req, resp);
                break;
            default:
                showBookingForm(req, resp);
                break;
        }
    }
    
    private void showBookingForm(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        
        HttpSession session = req.getSession(false);
        
        if(session == null || session.getAttribute("user") == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }
        
        List<Doctor> doctors = doctorDAO.findAll();
        
        // pre-select doctor is do if doctorId is passed
        String doctorIdParameter = req.getParameter("doctorId");
        if(doctorIdParameter != null && !doctorIdParameter.isEmpty()) {
            req.setAttribute("selectedDoctorId", Long.parseLong(doctorIdParameter));
            System.out.println("here is the doctor id bro : "+doctorIdParameter);
        }
        
        req.setAttribute("doctors", doctors);
        req.setAttribute("pageTitle", "Book Appointment");
        req.setAttribute("pageContent", "user/book-appointment.jsp");
        req.getRequestDispatcher("/layout.jsp").forward(req, resp);
    }
    
    // book appt
    private void bookAppointment(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        
        HttpSession session = req.getSession(false);
        if(session == null || session.getAttribute("user") == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }
        
        User user = (User) session.getAttribute("user");
        
        try {
            Long doctorId = Long.parseLong(req.getParameter("doctorId"));
            LocalDate date = LocalDate.parse(req.getParameter("date"));
            LocalTime time = LocalTime.parse(req.getParameter("time"));
            
            Appointment appointment = new Appointment();
            
            appointment.setPatientId(user.getId());
            appointment.setDoctorId(doctorId);
            appointment.setDate(date);
            appointment.setTime(time);
            appointment.setStatus("PENDING");
            
            boolean saved = appointmentDAO.save(appointment);
            
            if(saved) {
                req.getSession().setAttribute("successMessage", "appointment book is successfull, Please wait bro");
            } else {
                req.getSession().setAttribute("errorMessage", "Fail to book appointment bro.try again.");
            }
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        
        resp.sendRedirect(req.getContextPath() + "/patient/book-appointment");
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        doGet(req, resp);
    }
}