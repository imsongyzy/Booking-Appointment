package controller;

import java.io.IOException;
import dao.DoctorDAO;
import dao.UserDAO;
import entity.Doctor;
import entity.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/doctor/profile")
public class DoctorProfileController extends HttpServlet {
    
    private final DoctorDAO docDAO = new DoctorDAO();
    private final UserDAO userDAO = new UserDAO();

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
        if(mode == null) mode = "view";
        
        switch(mode) {
            case "view":
                showProfile(req, resp, user, doc);
                break;
            case "updateProfile":
                updateProfile(req, resp, doc);
                break;
            case "changePassword":
                changePassword(req, resp, user);
                break;
            default:
                showProfile(req, resp, user, doc);
                break;
        }
    }
    
    private void showProfile(HttpServletRequest req, HttpServletResponse resp, User user, Doctor doc)
            throws ServletException, IOException {
        
        req.setAttribute("doctor", doc);
        req.setAttribute("user", user);
        req.setAttribute("pageTitle", "My Profile");
        req.setAttribute("pageContent", "doctor/profile.jsp");
        req.getRequestDispatcher("/doctor-layout.jsp").forward(req, resp);
    }
    
    private void updateProfile(HttpServletRequest req, HttpServletResponse resp, Doctor doc)
            throws IOException {
        
        String specialization = req.getParameter("specialization");
        doc.setSpecialization(specialization);
        docDAO.update(doc);
        
        req.getSession().setAttribute("successMsg", "profile updated!");
        resp.sendRedirect(req.getContextPath() + "/doctor/profile");
    }
    
    private void changePassword(HttpServletRequest req, HttpServletResponse resp, User user)
            throws IOException {
        
        String oldPass = req.getParameter("oldPassword");
        String newPass = req.getParameter("newPassword");
        String confirmPass = req.getParameter("confirmPassword");
        
        if(!user.getPassword().equals(oldPass)) {
            req.getSession().setAttribute("errorMsg", "Old password is wrong!");
            resp.sendRedirect(req.getContextPath() + "/doctor/profile");
            return;
        }
        
        if(!newPass.equals(confirmPass)) {
            req.getSession().setAttribute("errorMsg", "Passwords do not match!");
            resp.sendRedirect(req.getContextPath() + "/doctor/profile");
            return;
        }
        
        user.setPassword(newPass);
        userDAO.update(user, user.getId());
        
        req.getSession().setAttribute("successMsg", "Password changed!");
        resp.sendRedirect(req.getContextPath() + "/doctor/profile");
    }
    
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        doGet(req, resp);
    }
}