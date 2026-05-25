package controller;

import java.io.IOException;
import java.util.List;

import dao.DepartmentDAO;
import dao.DoctorDAO;
import entity.Doctor;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/home")
public class HomeController extends HttpServlet {

	private final DoctorDAO doctorDAO = new DoctorDAO();
	private final DepartmentDAO departmentDAO = new DepartmentDAO();
	
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
    	
    	int totalDoctor = doctorDAO.countAll();
    	int totalDepartment = departmentDAO.countAll();
    	
    	List <Doctor> doctors = doctorDAO.findAll();
    	
    	req.setAttribute("totalDoctor", totalDoctor);
    	req.setAttribute("totalDepartment", totalDepartment);
    	req.setAttribute("doctors", doctors);
    	
        req.setAttribute("pageTitle", "Home");
        req.setAttribute("pageContent", "home.jsp");
        req.getRequestDispatcher("layout.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        doGet(req, resp);
    }
}