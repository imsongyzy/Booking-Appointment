package controller;

import dao.AppointmentDAO;
import dao.DoctorDAO;
import dao.PatientDAO;
import entity.Appointment;
import entity.Doctor;
import entity.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/doctor/dashboard")
public class DoctorDashboardController extends HttpServlet {

    private final AppointmentDAO aptDAO = new AppointmentDAO();
    private final DoctorDAO docDAO = new DoctorDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("user") == null) 
        {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        User user = (User) session.getAttribute("user");
        
        if (!"DOCTOR".equals(user.getRole())) {
            resp.sendRedirect(req.getContextPath() + "/home");
            return;
        }

        Doctor doc = docDAO.findByUserId(user.getId());
        session.setAttribute("doctor", doc);

        String mode = req.getParameter("mode");
        if (mode == null) {
        	
        	mode = "";
        }

        switch (mode) {
            case "COMPLETE":
                markComplete(req, resp);
                break;
            default:
                showDashboard(req, resp);
                break;
        }
    }

    //Dashboard 
    private void showDashboard(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession();
        Doctor doc = (Doctor) session.getAttribute("doctor");

        // get today schedule
        LocalDate today = LocalDate.now();
        List<Appointment> allToday = aptDAO.findByDoctorIdAndDate(doc.getId(), today);
        System.out.println("login doctor id is : "+doc.getId());
        System.out.println("test list size : "+allToday);
        
      
        int totalToday = allToday.size();
        int completed = 0;
        int pending = 0;
        List<Appointment> todayList = new ArrayList<>();

        for (Appointment a : allToday) {
            if ("COMPLETED".equals(a.getStatus())) {
                completed++;
            } else if ("PENDING".equals(a.getStatus()) || "CONFIRMED".equals(a.getStatus())) {
                pending++;
            }
            todayList.add(a);
        }
        
        AppointmentDAO dao = new AppointmentDAO();
        int patientcount = dao.countconfirmPatients(doc.getId());
        
        req.setAttribute("todayCount", totalToday);
        req.setAttribute("doneCount", completed);
        req.setAttribute("pendingCount", pending);
        req.setAttribute("todayList", todayList);
        req.setAttribute("myPatientCount", patientcount);
        
        req.setAttribute("pageTitle", "Doctor Dashboard");
        req.setAttribute("pageContent", "doctor/dashboard.jsp");
        req.getRequestDispatcher("/doctor-layout.jsp").forward(req, resp);
    }

    // mark appt complete
    private void markComplete(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {

        String idParam = req.getParameter("id");
        if (idParam != null && !idParam.isEmpty()) {
            Long aptId = Long.parseLong(idParam);
            boolean ok = aptDAO.updateStatus(aptId, "COMPLETED");
            
            if (ok) {
                req.getSession().setAttribute("successMsg", "Appointment is complete");
            } else {
                req.getSession().setAttribute("errorMsg", "Something is wrong bro");
            }
        }
        
        resp.sendRedirect(req.getContextPath() + "/doctor/dashboard");
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        doGet(req, resp);
    }
}