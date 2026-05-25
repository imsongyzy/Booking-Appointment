package controller;

import java.io.IOException;
import java.time.LocalDate;
import java.util.List;
import dao.AppointmentDAO;
import dao.DepartmentDAO;
import dao.DoctorDAO;
import dao.PatientDAO;
import entity.Appointment;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/admin/dashboard")
public class AdminDashboardController extends HttpServlet {
    
    private final DoctorDAO doctorDAO = new DoctorDAO();
    private final PatientDAO patientDAO = new PatientDAO();
    private final AppointmentDAO appointmentDAO = new AppointmentDAO();
    private final DepartmentDAO departmentDAO = new DepartmentDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        
        HttpSession session = req.getSession(false);
        if(session == null || session.getAttribute("adminUser") == null) {
            resp.sendRedirect(req.getContextPath() + "/admin/login");
            return;
        }
                

        int totalDoctors = doctorDAO.countAll();
        int totalPatients = patientDAO.countAll();
        int totalDepartments = departmentDAO.countAll();
        int todayAppointments = appointmentDAO.countToday();
        
        //for pie Chart
        int pendingCount = appointmentDAO.countByStatus("PENDING");
        int confirmedCount = appointmentDAO.countByStatus("CONFIRMED");
        int cancelledCount = appointmentDAO.countByStatus("CANCELLED");
        int completedCount = appointmentDAO.countByStatus("COMPLETED");
        
        String[] weekDays = {"Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"};
        int[] weeklyCounts = new int[7];
        
        LocalDate today = LocalDate.now();
        int currentDayOfWeek = today.getDayOfWeek().getValue();
        LocalDate startOfWeek = today.minusDays(currentDayOfWeek - 1);
        
        for (int i = 0; i < 7; i++) {
            LocalDate date = startOfWeek.plusDays(i);
            List<Appointment> appointments = appointmentDAO.findByDate(date);
            weeklyCounts[i] = appointments.size();
        }
        
        List<Appointment> recentAppointments = appointmentDAO.findRecent(5);
        
        req.setAttribute("totalDoctors", totalDoctors);
        req.setAttribute("totalPatients", totalPatients);
        req.setAttribute("totalDepartments", totalDepartments);
        req.setAttribute("todayAppointments", todayAppointments);
        
        req.setAttribute("pendingCount", pendingCount);
        req.setAttribute("confirmedCount", confirmedCount);
        req.setAttribute("cancelledCount", cancelledCount);
        req.setAttribute("completedCount", completedCount);
        
        req.setAttribute("weekDays", weekDays);
        req.setAttribute("weeklyCounts", weeklyCounts);
        
        req.setAttribute("recentAppointments", recentAppointments);
        
        req.setAttribute("pageTitle", "Dashboard");
        req.setAttribute("pageContent", "admin/dashboard-home.jsp");
        req.getRequestDispatcher("/admin-layout.jsp").forward(req, resp);
    }
}