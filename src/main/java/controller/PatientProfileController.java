package controller;

import java.io.IOException;
import java.time.LocalDate;
import dao.PatientDAO;
import entity.Patient;
import entity.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/patient/profile")
public class PatientProfileController extends HttpServlet {
    
    private final PatientDAO patientDAO = new PatientDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        
        HttpSession session = req.getSession(false);
        if(session == null || session.getAttribute("user") == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }
        
        User user = (User) session.getAttribute("user");
        Patient patient = patientDAO.findByUserId(user.getId());
        
        req.setAttribute("patient", patient);
        req.setAttribute("pageTitle", "My Profile");
        req.setAttribute("pageContent", "user/profile.jsp");
        req.getRequestDispatcher("/layout.jsp").forward(req, resp);
    }
    
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        
        HttpSession session = req.getSession();
        User user = (User) session.getAttribute("user");
        
        Patient patient = patientDAO.findByUserId(user.getId());
        
        if(patient == null) {
            patient = new Patient();
            patient.setUserId(user.getId());
        }
        
        patient.setName(req.getParameter("name"));
        patient.setEmail(user.getEmail());
        patient.setPhone(req.getParameter("phone"));
        patient.setGender(req.getParameter("gender"));
        
        String ageStr = req.getParameter("age");
        if(ageStr != null && !ageStr.isEmpty()) {
            patient.setAge(Integer.parseInt(ageStr));
        }
        
        patient.setBloodGroup(req.getParameter("bloodGroup"));
        patient.setAddress(req.getParameter("address"));
        
        String dobStr = req.getParameter("dob");
        if(dobStr != null && !dobStr.isEmpty()) {
            patient.setDob(LocalDate.parse(dobStr));
        }
        
        boolean updated = patientDAO.update(patient);
        
        if(updated) {
            req.setAttribute("successMessage", "profile update is successfull");
        } else {
            req.setAttribute("errorMessage", "fail to update profile bro");
        }
        
        req.setAttribute("patient", patient);
        req.setAttribute("pageTitle", "My Profile");
        req.setAttribute("pageContent", "user/profile.jsp");
        req.getRequestDispatcher("/layout.jsp").forward(req, resp);
    }
}