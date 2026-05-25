package controller;

import java.io.IOException;
import dao.UserDAO;
import entity.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/admin/login")
public class AdminLoginController extends HttpServlet {
	
	
    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
    	
        String mode = req.getParameter("mode");
        if (mode == null) mode = "LOGIN";
        
        switch (mode) {
            case "LOGIN":
                showLoginForm(req, resp);
                break;
            case "CHECK":
                loginAdmin(req, resp);
                break;
            case "LOGOUT":
                logoutAdmin(req, resp);
                break;
            default:
                showLoginForm(req, resp);
                break;
        }
    }

    private void logoutAdmin(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if(session != null) 
        	session.invalidate(); //it mean session ko phyt pik tr
        resp.sendRedirect(req.getContextPath() + "/admin/login");
    }

    private void loginAdmin(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        
        String email = req.getParameter("email");
        String password = req.getParameter("password");
        
        User user = userDAO.login(email, password);
        
        if(user == null) {
            req.setAttribute("loginError", "wrong email or password");
            showLoginForm(req, resp);
        }
        else if(!"ADMIN".equals(user.getRole())) {
            req.setAttribute("loginError", "Access for Admin only broski.");
            showLoginForm(req, resp);
        }
        else {
            HttpSession session = req.getSession();
            session.setAttribute("adminUser", user);
            resp.sendRedirect(req.getContextPath() + "/admin/dashboard");
        }
    }

    private void showLoginForm(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        req.getRequestDispatcher("/admin/admin-login.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        doGet(req, resp);
    }
}