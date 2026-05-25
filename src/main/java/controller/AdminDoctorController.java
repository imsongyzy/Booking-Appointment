package controller;

import java.io.IOException;
import java.util.List;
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

@WebServlet("/admin/doctor")
public class AdminDoctorController extends HttpServlet {
    
    private final DoctorDAO doctorDAO = new DoctorDAO();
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
                listDoctors(req, resp);
                break;
            case "add":
                showAddForm(req, resp);
                break;
            case "edit":
                showEditForm(req, resp);
                break;
            case "delete":
                deleteDoctor(req, resp);
                break;
            default:
                listDoctors(req, resp);
                break;
        }
    }
    

    private void listDoctors(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        
        String search = req.getParameter("search");
        List<Doctor> doctors;
        
        if(search != null && !search.trim().isEmpty()) {
            doctors = doctorDAO.searchByName(search);
            req.setAttribute("searchKeyword", search);
        } else {
            doctors = doctorDAO.findAll();
        }
        
        req.setAttribute("doctors", doctors);
        req.setAttribute("pageTitle", "Manage Doctors");
        req.setAttribute("pageContent", "admin/doctor-list.jsp");
        req.getRequestDispatcher("/admin-layout.jsp").forward(req, resp);
    }

    private void showAddForm(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        
        req.setAttribute("pageTitle", "Add Doctor");
        req.setAttribute("pageContent", "admin/doctor-add.jsp");
        req.getRequestDispatcher("/admin-layout.jsp").forward(req, resp);
    }

    private void showEditForm(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        
        Long id = Long.parseLong(req.getParameter("id"));
        Doctor doctor = doctorDAO.findById(id);
        
        if(doctor != null) {
            req.setAttribute("doctor", doctor);
            req.setAttribute("pageTitle", "Edit Doctor");
            req.setAttribute("pageContent", "admin/doctor-edit.jsp");
            req.getRequestDispatcher("/admin-layout.jsp").forward(req, resp);
        } else {
            resp.sendRedirect(req.getContextPath() + "/admin/doctor?action=list");
        }
    }
    
    private void deleteDoctor(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        
        Long id = Long.parseLong(req.getParameter("id"));
        boolean deleted = doctorDAO.delete(id);
        
        if(deleted) {
            req.getSession().setAttribute("successMessage", "Doctor deleted successfull");
        } else {
            req.getSession().setAttribute("errorMessage", "Fail to delete doctor broski");
        }
        
        resp.sendRedirect(req.getContextPath() + "/admin/doctor?action=list");
    }
    
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        
        String action = req.getParameter("action");
        
        if("add".equals(action)) {
            addDoctor(req, resp);
        } else if("edit".equals(action)) {
            updateDoctor(req, resp);
        } else {
            resp.sendRedirect(req.getContextPath() + "/admin/doctor");
        }
    }
    
    private void addDoctor(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        
        String name = req.getParameter("name");
        String email = req.getParameter("email");
        String password = req.getParameter("password");
        String specialization = req.getParameter("specialization");
        Long departmentId = Long.parseLong(req.getParameter("departmentId"));
        
        User user = new User();
        user.setName(name);
        user.setEmail(email);
        user.setPassword(password);
        user.setRole("DOCTOR");
        
        User savedUser = userDAO.save(user);
        
        if(savedUser != null) {
            Doctor doctor = new Doctor();
            doctor.setName(name);
            doctor.setUserId(savedUser.getId());
            doctor.setDepartmentId(departmentId);
            doctor.setSpecialization(specialization);
            
            boolean saved = doctorDAO.save(doctor);
            
            if(saved) {
                req.getSession().setAttribute("successMessage", "doctor add is successfull");
            } else {
                req.getSession().setAttribute("errorMessage", "Fail to add doctor ski");
            }
        } else {
            req.getSession().setAttribute("errorMessage", "fail to create user account bro");
        }
        
        resp.sendRedirect(req.getContextPath() + "/admin/doctor?action=list");
    }
    
    private void updateDoctor(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        
        Long id = Long.parseLong(req.getParameter("id"));
        String name = req.getParameter("name");
        String specialization = req.getParameter("specialization");
        Long departmentId = Long.parseLong(req.getParameter("departmentId"));
        
        Doctor doctor = doctorDAO.findById(id);
        
        if(doctor != null) {
            doctor.setName(name);
            doctor.setSpecialization(specialization);
            doctor.setDepartmentId(departmentId);
            
            boolean updated = doctorDAO.update(doctor);
            
            if(updated) {
                req.getSession().setAttribute("successMessage", "doctor updat is successfull");
            } else {
                req.getSession().setAttribute("errorMessage", "fail 2 update doctor");
            }
        }
        
        resp.sendRedirect(req.getContextPath() + "/admin/doctor?action=list");
    }
}