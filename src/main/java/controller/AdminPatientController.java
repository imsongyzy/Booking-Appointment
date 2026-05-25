package controller;

import java.io.IOException;
import java.time.LocalDate;
import java.util.List;
import dao.PatientDAO;
import dao.UserDAO;
import entity.Patient;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/admin/patient")
public class AdminPatientController extends HttpServlet {
    
    private final PatientDAO patientDAO = new PatientDAO();
    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        
        HttpSession session = req.getSession(false);
        if(session == null || session.getAttribute("adminUser") == null) {
            resp.sendRedirect(req.getContextPath() + "/admin/login");
            return;
        }
        
        String action = req.getParameter("action");
        if(action == null) action = "list";
        
        switch(action) {
            case "list":
                listPatients(req, resp);
                break;
            case "add":
                showAddForm(req, resp);
                break;
            case "edit":
                showEditForm(req, resp);
                break;
            case "delete":
                deletePatient(req, resp);
                break;
            default:
                listPatients(req, resp);
                break;
        }
    }
    
    // to show patient list
    private void listPatients(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        
        String search = req.getParameter("search");
        List<Patient> patients;
        
        if(search != null && !search.trim().isEmpty()) {
            patients = patientDAO.searchByName(search);
            req.setAttribute("searchKeyword", search);
            
        } else {
            patients = patientDAO.findAll();
        }
        
        req.setAttribute("patients", patients);
        req.setAttribute("pageTitle", "Manage Patients");
        req.setAttribute("pageContent", "admin/patient-list.jsp");
        req.getRequestDispatcher("/admin-layout.jsp").forward(req, resp);
    }
    
    private void showAddForm(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        
        req.setAttribute("pageTitle", "Add Patient");
        req.setAttribute("pageContent", "admin/patient-add.jsp");
        req.getRequestDispatcher("/admin-layout.jsp").forward(req, resp);
    }
    

    private void showEditForm(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        
        Long id = Long.parseLong(req.getParameter("id"));
        Patient patient = patientDAO.findById(id);
        
        if(patient != null) {
            req.setAttribute("patient", patient);
            req.setAttribute("pageTitle", "Edit Patient");
            req.setAttribute("pageContent", "admin/patient-edit.jsp");
            req.getRequestDispatcher("/admin-layout.jsp").forward(req, resp);
        } else {
            resp.sendRedirect(req.getContextPath() + "/admin/patient?action=list");
        }
    }
    

    private void deletePatient(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        
        Long id = Long.parseLong(req.getParameter("id"));
        
        Patient patient = patientDAO.findById(id);
        Long userId = patient.getUserId();
        
        boolean deleted = patientDAO.delete(id);
        
        if(deleted && userId != null) {
        	userDAO.delete(userId);
            req.getSession().setAttribute("successMessage", "patient delete is success");
        } else {
            req.getSession().setAttribute("errorMessage", "fail to delete patient");
        }
        
        resp.sendRedirect(req.getContextPath() + "/admin/patient?action=list");
    }
    
  
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        
        String action = req.getParameter("action");
        
        if("add".equals(action)) {
            addPatient(req, resp);
        } else if("edit".equals(action)) {
            updatePatient(req, resp);
        } else {
            resp.sendRedirect(req.getContextPath() + "/admin/patient");
        }
    }
    
   
    private void addPatient(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        
        try {
            String name = req.getParameter("name");
            String email = req.getParameter("email");
            String gender = req.getParameter("gender");
            Integer age = Integer.parseInt(req.getParameter("age"));
            String address = req.getParameter("address");
            String phone = req.getParameter("phone");
            LocalDate registrationDate = LocalDate.now(); // Today date
            String bloodGroup = req.getParameter("bloodGroup");
            LocalDate dob = LocalDate.parse(req.getParameter("dob"));
            
            Patient patient = new Patient();
            patient.setName(name);
            patient.setEmail(email);
            patient.setGender(gender);
            patient.setAge(age);
            patient.setAddress(address);
            patient.setPhone(phone);
            patient.setRegistrationDate(registrationDate);
            patient.setBloodGroup(bloodGroup);
            patient.setDob(dob);
            
            boolean saved = patientDAO.save(patient);
            
            if(saved) {
                req.getSession().setAttribute("successMessage", "Patient add is successfull");
            } else {
                req.getSession().setAttribute("errorMessage", "fail to add patient");
            }
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        
        resp.sendRedirect(req.getContextPath() + "/admin/patient?action=list");
    }
    
    private void updatePatient(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        
        try {
            Long id = Long.parseLong(req.getParameter("id"));
            String name = req.getParameter("name");
            String email = req.getParameter("email");
            String gender = req.getParameter("gender");
            Integer age = Integer.parseInt(req.getParameter("age"));
            String address = req.getParameter("address");
            String phone = req.getParameter("phone");
            String bloodGroup = req.getParameter("bloodGroup");
            LocalDate dob = LocalDate.parse(req.getParameter("dob"));
            
            Patient patient = patientDAO.findById(id);
            
            if(patient != null) {
                patient.setName(name);
                patient.setEmail(email);
                patient.setGender(gender);
                patient.setAge(age);
                patient.setAddress(address);
                patient.setPhone(phone);
                patient.setBloodGroup(bloodGroup);
                patient.setDob(dob);
                
                boolean updated = patientDAO.update(patient);
                
                if(updated) {
                    req.getSession().setAttribute("successMessage", "patient updated is successfull");
                } else {
                    req.getSession().setAttribute("errorMessage", "Fail to update patient");
                }
            } else {
                req.getSession().setAttribute("errorMessage", "patient not found");
                System.out.println("Patient can't find");
            }
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        
        resp.sendRedirect(req.getContextPath() + "/admin/patient?action=list");
    }
}