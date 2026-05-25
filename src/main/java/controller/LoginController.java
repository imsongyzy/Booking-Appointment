package controller;

import java.io.IOException;
import java.time.LocalDate;
import dao.PatientDAO;
import dao.UserDAO;
import entity.Patient;
import entity.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/login")
public class LoginController extends HttpServlet {
    
    private final UserDAO userDAO = new UserDAO();
    private final PatientDAO patientDAO = new PatientDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        
        String mode = req.getParameter("mode");
        
        if(mode == null) mode = "LOGIN";
        
        switch(mode) {
            case "LOGIN":
                showLoginForm(req, resp);
                break;
            case "CHECK":
                loginUser(req, resp);
                break;
            case "REGISTER":
                showRegisterForm(req, resp);  
                break;
            case "REGISTER_SUBMIT":
                registerUser(req, resp);      
                break;
            case "LOGOUT":
                logoutUser(req, resp);
                break;
            default:
                showLoginForm(req, resp);
                break;
        }
    }

    
    private void showLoginForm(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        
        HttpSession session = req.getSession(false);
        if(session != null && session.getAttribute("user") != null) {
            resp.sendRedirect(req.getContextPath() + "/home");
            return;
        }
        
        req.setAttribute("pageTitle", "Login");
        req.setAttribute("pageContent", "user/login.jsp");
        req.getRequestDispatcher("/login-layout.jsp").forward(req, resp);
    }
    
    private void showRegisterForm(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        
        req.setAttribute("pageTitle", "Register");
        req.setAttribute("pageContent", "user/register.jsp");
        req.getRequestDispatcher("/login-layout.jsp").forward(req, resp);
    }

    //logout
    private void logoutUser(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        
        HttpSession session = req.getSession(false);
        if(session != null) {
            session.invalidate();
        }
        resp.sendRedirect(req.getContextPath() + "/home");
    }

    private void loginUser(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        
        String email = req.getParameter("email");
        String password = req.getParameter("password");
        
        User user = userDAO.login(email, password);
        
        if(user == null) {
            req.setAttribute("loginError", "wrong email or pswd");
            showLoginForm(req, resp);
            return;
        }
        
        HttpSession session = req.getSession();
        session.setAttribute("user", user);
        
        	
        String role = user.getRole();
        switch(role) {
            case "DOCTOR":
                resp.sendRedirect(req.getContextPath() + "/doctor/dashboard");
                break;
            case "PATIENT":
                resp.sendRedirect(req.getContextPath() + "/patient/dashboard");
                break;
            default:
                resp.sendRedirect(req.getContextPath() + "/home");
                break;
        }
    }
    
    private void registerUser(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        
        String name = req.getParameter("name");
        String email = req.getParameter("email");
        String password = req.getParameter("password");
        String confirmPassword = req.getParameter("confirmPassword");
        
        String gender = req.getParameter("gender");
        String ageStr = req.getParameter("age");
        String phone = req.getParameter("phone");
        String bloodGroup = req.getParameter("bloodGroup");
        String dobStr = req.getParameter("dob");
        String address = req.getParameter("address");
        
        if(!password.equals(confirmPassword)) {
            req.setAttribute("errorMessage", "pswd is not match");
            showRegisterForm(req, resp);
            return;
        }
        
        User existingUser = userDAO.findByEmail(email);
        if(existingUser != null) {
            req.setAttribute("errorMessage", "Email is already register");
            showRegisterForm(req, resp);
            return;
        }
        
        User newUser = new User();
        newUser.setName(name);
        newUser.setEmail(email);
        newUser.setPassword(password);
        newUser.setRole("PATIENT");
        
        User savedUser = userDAO.save(newUser);
        
        if(savedUser != null) {
        	
            Patient newPatient = new Patient();
            newPatient.setUserId(savedUser.getId());
            newPatient.setName(name);
            newPatient.setEmail(email);
            newPatient.setGender(gender);
            newPatient.setPhone(phone);
            newPatient.setBloodGroup(bloodGroup);
            newPatient.setAddress(address);
            newPatient.setRegistrationDate(LocalDate.now());
            
            if(ageStr != null && !ageStr.isEmpty()) {
                newPatient.setAge(Integer.parseInt(ageStr));
            }
            if(dobStr != null && !dobStr.isEmpty()) {
                newPatient.setDob(LocalDate.parse(dobStr));
            }
            
            patientDAO.save(newPatient);
            
            req.setAttribute("successMessage", "Register is successful, pls login.");
            showLoginForm(req, resp);
        } else {
            req.setAttribute("errorMessage", "Registration is failed!");
            showRegisterForm(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        doGet(req, resp);
    }
}