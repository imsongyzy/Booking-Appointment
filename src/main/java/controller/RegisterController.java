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

@WebServlet("/register")
public class RegisterController extends HttpServlet {

    private final UserDAO userDAO = new UserDAO();
    private final PatientDAO patientDAO = new PatientDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        
        String mode = req.getParameter("mode");
        if (mode == null) mode = "FORM";
        
        switch (mode) {
            case "FORM":
                showRegisterForm(req, resp);
                break;
            case "SUBMIT":
                registerUser(req, resp);
                break;
            default:
                showRegisterForm(req, resp);
                break;
        }
    }

    private void showRegisterForm(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        
        req.setAttribute("pageTitle", "Register");
        req.setAttribute("pageContent", "user/register.jsp");
        req.getRequestDispatcher("/layout.jsp").forward(req, resp);
    }

    private void registerUser(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        
        // get form data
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
        
        if (!password.equals(confirmPassword)) {
            req.setAttribute("errorMessage", "Password is not matching");
            showRegisterForm(req, resp);
            return;
        }
        
        User existing = userDAO.findByEmail(email);
        if (existing != null) {
            req.setAttribute("errorMessage", "Email is already register");
            showRegisterForm(req, resp);
            return;
        }
        
        // create user
        User newUser = new User();
        newUser.setName(name);
        newUser.setEmail(email);
        newUser.setPassword(password);
        newUser.setRole("PATIENT");
        
        User savedUser = userDAO.save(newUser);
        
        if (savedUser != null) {
            // create patient
            Patient newPatient = new Patient();
            newPatient.setUserId(savedUser.getId());
            newPatient.setName(name);
            newPatient.setEmail(email);
            newPatient.setGender(gender);
            newPatient.setPhone(phone);
            newPatient.setBloodGroup(bloodGroup);
            newPatient.setAddress(address);
            newPatient.setRegistrationDate(LocalDate.now());
            
            if (ageStr != null && !ageStr.isEmpty()) {
                newPatient.setAge(Integer.parseInt(ageStr));
            }
            if (dobStr != null && !dobStr.isEmpty()) {
                newPatient.setDob(LocalDate.parse(dobStr));
            }
            
            patientDAO.save(newPatient);
            
            req.setAttribute("successMessage", "Registration successful! Please login.");
            req.setAttribute("pageTitle", "Login");
            req.setAttribute("pageContent", "user/login.jsp");
            req.getRequestDispatcher("/layout.jsp").forward(req, resp);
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