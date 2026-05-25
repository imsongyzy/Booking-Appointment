package controller;

import java.io.IOException;
import java.util.List;
import dao.DepartmentDAO;
import entity.Department;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/admin/department")
public class AdminDepartmentController extends HttpServlet {
    
    private final DepartmentDAO departmentDAO = new DepartmentDAO();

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
                listDepartments(req, resp);
                break;
            case "add":
                showAddForm(req, resp);
                break;
            case "edit":
                showEditForm(req, resp);
                break;
            case "delete":
                deleteDepartment(req, resp);
                break;
            default:
                listDepartments(req, resp);
                break;
        }
    }
    
    private void listDepartments(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        
        String search = req.getParameter("search");
        List<Department> departments;
        
        if(search != null && !search.trim().isEmpty()) {
            departments = departmentDAO.searchByName(search);
            req.setAttribute("searchKeyword", search);
        } else {
            departments = departmentDAO.findAll();
        }
        
        req.setAttribute("departments", departments);
        req.setAttribute("pageTitle", "Manage Departments");
        req.setAttribute("pageContent", "admin/department-list.jsp");
        req.getRequestDispatcher("/admin-layout.jsp").forward(req, resp);
    }
    
    private void showAddForm(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        
        req.setAttribute("pageTitle", "Add Department");
        req.setAttribute("pageContent", "admin/department-add.jsp");
        req.getRequestDispatcher("/admin-layout.jsp").forward(req, resp);
    }
    
    private void showEditForm(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        
        Long id = Long.parseLong(req.getParameter("id"));
        Department department = departmentDAO.findById(id);
        
        if(department != null) {
            req.setAttribute("department", department);
            req.setAttribute("pageTitle", "Edit Department");
            req.setAttribute("pageContent", "admin/department-edit.jsp");
            req.getRequestDispatcher("/admin-layout.jsp").forward(req, resp);
        } else {
            resp.sendRedirect(req.getContextPath() + "/admin/department?action=list");
        }
    }
    
    private void deleteDepartment(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        
        Long id = Long.parseLong(req.getParameter("id"));
        boolean deleted = departmentDAO.delete(id);
        
        if(deleted) {
            req.getSession().setAttribute("successMessage", "Department deleted successfully!");
        } else {
            req.getSession().setAttribute("errorMessage", "Failed to delete department!");
        }
        
        resp.sendRedirect(req.getContextPath() + "/admin/department?action=list");
    }
    
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        
        String action = req.getParameter("action");
        
        if("add".equals(action)) {
            addDepartment(req, resp);
        } else if("edit".equals(action)) {
            updateDepartment(req, resp);
        } else {
            resp.sendRedirect(req.getContextPath() + "/admin/department");
        }
    }
    
    private void addDepartment(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        
        try {
            String name = req.getParameter("name");
            String description = req.getParameter("description");
            
            Department department = new Department();
            department.setName(name);
            department.setDescription(description);
            
            boolean saved = departmentDAO.save(department);
            
            if(saved) {
                req.getSession().setAttribute("successMessage", "department add is successfull");
            } else {
                req.getSession().setAttribute("errorMessage", "Failed to add department!");
            }
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        
        resp.sendRedirect(req.getContextPath() + "/admin/department?action=list");
    }
    
    private void updateDepartment(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        
        try {
            Long id = Long.parseLong(req.getParameter("id"));
            String name = req.getParameter("name");
            String description = req.getParameter("description");
            
            Department department = new Department();
            department.setId(id);
            department.setName(name);
            department.setDescription(description);
            
            boolean updated = departmentDAO.update(department);
            
            if(updated) {
                req.getSession().setAttribute("successMessage", "department update is successfull");
            } else {
                req.getSession().setAttribute("errorMessage", "Fail to update department");
            }
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        
        resp.sendRedirect(req.getContextPath() + "/admin/department?action=list");
    }
}