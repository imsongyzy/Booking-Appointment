package dao;

import java.sql.*;
import java.time.LocalDate;
import java.time.LocalTime;
import java.util.ArrayList;
import java.util.List;
import entity.Appointment;
import util.DBUtil;

public class AppointmentDAO {

    // for create appt
    public boolean save(Appointment appointment) {
        String sql = "INSERT INTO appointment (patient_id, doctor_id, date, time, status) VALUES (?, ?, ?, ?, ?)";
        
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            
            ps.setLong(1, appointment.getPatientId());
            ps.setLong(2, appointment.getDoctorId());
            ps.setDate(3, Date.valueOf(appointment.getDate()));
            ps.setTime(4, Time.valueOf(appointment.getTime()));
            ps.setString(5, appointment.getStatus());
            
            int rows = ps.executeUpdate();
            
            if (rows > 0) {
                ResultSet rs = ps.getGeneratedKeys();
                if (rs.next()) {
                    appointment.setId(rs.getLong(1));
                }
                return true;
            }
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        
        return false;
    }
    
    //to find all
    public List<Appointment> findAll() {
        List<Appointment> list = new ArrayList<>();
        String sql = "SELECT a.*, u.username as patient_name, d.name as doctor_name, d.specialization " +
                     "FROM appointment a, user u, doctor d " +
                     "WHERE a.patient_id = u.id AND a.doctor_id = d.id " +
                     "ORDER BY a.date DESC, a.time DESC";
        
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            
            while (rs.next()) {
                Appointment app = new Appointment(
                    rs.getLong("id"),
                    rs.getLong("patient_id"),
                    rs.getLong("doctor_id"),
                    rs.getDate("date").toLocalDate(),
                    rs.getTime("time").toLocalTime(),
                    rs.getString("status")
                );
                // for display
                app.setPatientName(rs.getString("patient_name"));
                app.setDoctorName(rs.getString("doctor_name"));
                app.setSpecialization(rs.getString("specialization"));
                list.add(app);
            }
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
    
    //find by id
    public Appointment findById(Long id) {
        String sql = "SELECT a.*, u.username as patient_name, d.name as doctor_name, d.specialization " +
                     "FROM appointment a, user u, doctor d " +
                     "WHERE a.patient_id = u.id AND a.doctor_id = d.id AND a.id = ?";
        
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setLong(1, id);
            ResultSet rs = ps.executeQuery();
            
            if (rs.next()) {
                Appointment app = new Appointment(
                    rs.getLong("id"),
                    rs.getLong("patient_id"),
                    rs.getLong("doctor_id"),
                    rs.getDate("date").toLocalDate(),
                    rs.getTime("time").toLocalTime(),
                    rs.getString("status")
                );
                app.setPatientName(rs.getString("patient_name"));
                app.setDoctorName(rs.getString("doctor_name"));
                app.setSpecialization(rs.getString("specialization"));
                return app;
            }
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }
    
    // find by date
    public List<Appointment> findByDate(LocalDate date) {
        List<Appointment> list = new ArrayList<>();
        String sql = "SELECT a.*, u.username as patient_name, d.name as doctor_name, d.specialization " +
                     "FROM appointment a, user u, doctor d " +
                     "WHERE a.patient_id = u.id AND a.doctor_id = d.id AND a.date = ? " +
                     "ORDER BY a.time";
        
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setDate(1, Date.valueOf(date));
            ResultSet rs = ps.executeQuery();
            
            while (rs.next()) {
                Appointment app = new Appointment(
                    rs.getLong("id"),
                    rs.getLong("patient_id"),
                    rs.getLong("doctor_id"),
                    rs.getDate("date").toLocalDate(),
                    rs.getTime("time").toLocalTime(),
                    rs.getString("status")
                );
                app.setPatientName(rs.getString("patient_name"));
                app.setDoctorName(rs.getString("doctor_name"));
                app.setSpecialization(rs.getString("specialization"));
                list.add(app);
            }
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
    
    // find by status
    public List<Appointment> findByStatus(String status) {
        List<Appointment> list = new ArrayList<>();
        String sql = "SELECT a.*, u.username as patient_name, d.name as doctor_name, d.specialization " +
                     "FROM appointment a, user u, doctor d " +
                     "WHERE a.patient_id = u.id AND a.doctor_id = d.id AND a.status = ? " +
                     "ORDER BY a.date DESC, a.time DESC";
        
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setString(1, status);
            ResultSet rs = ps.executeQuery();
            
            while (rs.next()) {
                Appointment app = new Appointment(
                    rs.getLong("id"),
                    rs.getLong("patient_id"),
                    rs.getLong("doctor_id"),
                    rs.getDate("date").toLocalDate(),
                    rs.getTime("time").toLocalTime(),
                    rs.getString("status")
                );
                app.setPatientName(rs.getString("patient_name"));
                app.setDoctorName(rs.getString("doctor_name"));
                app.setSpecialization(rs.getString("specialization"));
                list.add(app);
            }
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
    
    //update status
    public boolean updateStatus(Long id, String status) {
        String sql = "UPDATE appointment SET status = ? WHERE id = ?";
        
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setString(1, status);
            ps.setLong(2, id);
            
            return ps.executeUpdate() > 0;
            
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    
    //update appt
    public boolean update(Appointment appointment) {
        String sql = "UPDATE appointment SET patient_id = ?, doctor_id = ?, date = ?, time = ?, status = ? WHERE id = ?";
        
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setLong(1, appointment.getPatientId());
            ps.setLong(2, appointment.getDoctorId());
            ps.setDate(3, Date.valueOf(appointment.getDate()));
            ps.setTime(4, Time.valueOf(appointment.getTime()));
            ps.setString(5, appointment.getStatus());
            ps.setLong(6, appointment.getId());
            
            return ps.executeUpdate() > 0;
            
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    
    // delete
    public boolean delete(Long id) {
        String sql = "DELETE FROM appointment WHERE id = ?";
        
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setLong(1, id);
            return ps.executeUpdate() > 0;
            
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    
    //count by status
    public int countByStatus(String status) {
        String sql = "SELECT COUNT(*) FROM appointment WHERE status = ?";
        
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setString(1, status);
            ResultSet rs = ps.executeQuery();
            
            if (rs.next()) {
                return rs.getInt(1);
            }
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        
        return 0;
    }
    
    //count today appointment
    public int countToday() {
        String sql = "SELECT COUNT(*) FROM appointment WHERE date = CURDATE()";
        
        try (Connection con = DBUtil.getConnection();
        		
             PreparedStatement ps = con.prepareStatement(sql);
        		
             ResultSet rs = ps.executeQuery()) {
            
            if (rs.next()) {
                return rs.getInt(1);
            }
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        
        return 0;
    }
    
    //count all appt
    public int countAll() {
        String sql = "SELECT COUNT(*) FROM appointment";
        
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            
            if (rs.next()) {
                return rs.getInt(1);
            }
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        
        return 0;
    }
    
    //to find recent appointments
    public List<Appointment> findRecent(int limit) {
        List<Appointment> list = new ArrayList<>();
        String sql = "SELECT a.*, u.username as patient_name, d.name as doctor_name " +
                     "FROM appointment a, user u, doctor d " +
                     "WHERE a.patient_id = u.id AND a.doctor_id = d.id " +
                     "ORDER BY a.date DESC, a.time DESC LIMIT ?";
        
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setInt(1, limit);
            ResultSet rs = ps.executeQuery();
            
            while (rs.next()) {
                Appointment app = new Appointment(
                    rs.getLong("id"),
                    rs.getLong("patient_id"),
                    rs.getLong("doctor_id"),
                    rs.getDate("date").toLocalDate(),
                    rs.getTime("time").toLocalTime(),
                    rs.getString("status")
                );
                app.setPatientName(rs.getString("patient_name"));
                app.setDoctorName(rs.getString("doctor_name"));
                list.add(app);
            }
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
    
    //find by patient id
    public List<Appointment> findByPatientId(Long pid) {
        List<Appointment> list = new ArrayList<>();
        String sql = "SELECT a.*, d.name as doctor_name, d.specialization " +
                     "FROM appointment a, doctor d " +
                     "WHERE a.doctor_id = d.id AND a.patient_id = ? " +
                     "ORDER BY a.date DESC";
        
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setLong(1, pid);
            ResultSet rs = ps.executeQuery();
            
            while (rs.next()) {
                Appointment app = new Appointment(
                    rs.getLong("id"),
                    rs.getLong("patient_id"),
                    rs.getLong("doctor_id"),
                    rs.getDate("date").toLocalDate(),
                    rs.getTime("time").toLocalTime(),
                    rs.getString("status")
                );
                app.setDoctorName(rs.getString("doctor_name"));
                app.setSpecialization(rs.getString("specialization"));
                list.add(app);
            }
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
    
    //to find upcoming by patient id
    public List<Appointment> findUpcomingByPatientId(Long pid) {
        List<Appointment> list = new ArrayList<>();
        String sql = "SELECT a.*, d.name as doctor_name, d.specialization " +
                     "FROM appointment a, doctor d " +
                     "WHERE a.doctor_id = d.id AND a.patient_id = ? " +
                     "AND a.status IN ('PENDING', 'CONFIRMED') AND a.date >= CURDATE() " +
                     "ORDER BY a.date, a.time";
        
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setLong(1, pid);
            ResultSet rs = ps.executeQuery();
            
            while (rs.next()) {
                Appointment app = new Appointment(
                    rs.getLong("id"),
                    rs.getLong("patient_id"),
                    rs.getLong("doctor_id"),
                    rs.getDate("date").toLocalDate(),
                    rs.getTime("time").toLocalTime(),
                    rs.getString("status")
                );
                app.setDoctorName(rs.getString("doctor_name"));
                app.setSpecialization(rs.getString("specialization"));
                list.add(app);
            }
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
    
 // to get today appointment for a doctor
    public List<Appointment> getTodayAppointments(Long doctorId) {
        List<Appointment> list = new ArrayList<>();
        String sql = "SELECT * FROM appointment WHERE doctor_id = ? AND date = CURDATE() ORDER BY time";
        
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setLong(1, doctorId);
            ResultSet rs = ps.executeQuery();
            
            while (rs.next()) {
                Appointment app = new Appointment(
                    rs.getLong("id"),
                    rs.getLong("patient_id"),
                    rs.getLong("doctor_id"),
                    rs.getDate("date").toLocalDate(),
                    rs.getTime("time").toLocalTime(),
                    rs.getString("status")
                );
                list.add(app);
            }
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
    
 // ============ doctor appt by date
    public List<Appointment> findByDoctorIdAndDate(Long docId, LocalDate date) {
        List<Appointment> list = new ArrayList<>();
        
        String sql = "SELECT a.*, u.username as patient_name, p.phone as patient_phone " +
                "FROM appointment a, user u, patient p " +
                "WHERE a.patient_id = u.id AND u.id = p.user_id " +
                "AND a.doctor_id = ? AND a.date = ? " +
                "ORDER BY a.time";
        
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setLong(1, docId);
            ps.setDate(2, Date.valueOf(date));
            ResultSet rs = ps.executeQuery();
            
            while (rs.next()) {
                Appointment app = new Appointment(
                    rs.getLong("id"),
                    rs.getLong("patient_id"),
                    rs.getLong("doctor_id"),
                    rs.getDate("date").toLocalDate(),
                    rs.getTime("time").toLocalTime(),
                    rs.getString("status")
                );
                app.setPatientName(rs.getString("patient_name"));
                app.setPatientPhone(rs.getString("patient_phone"));
                
                list.add(app);
                
                
            }
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
    
    
    public int countconfirmPatients(Long doctorId) {
        String sql = "SELECT COUNT(DISTINCT patient_id) FROM appointment WHERE doctor_id = ? AND status IN ('CONFIRMED', 'COMPLETED')";
        
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setLong(1, doctorId);
            ResultSet rs = ps.executeQuery();
            
            if (rs.next()) {
                return rs.getInt(1);
            }
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        return 0;
    }
    
 // find all appointments for a doctor
    public List<Appointment> findByDoctorId(Long doctorId) {
        List<Appointment> list = new ArrayList<>();
        
        String sql = "SELECT a.*, u.username as patient_name " +
                     "FROM appointment a, user u " +
                     "WHERE a.patient_id = u.id AND a.doctor_id = ? " +
                     "ORDER BY a.date DESC, a.time DESC";
        
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setLong(1, doctorId);
            ResultSet rs = ps.executeQuery();
            
            while (rs.next()) {
                Appointment app = new Appointment(
                    rs.getLong("id"),
                    rs.getLong("patient_id"),
                    rs.getLong("doctor_id"),
                    rs.getDate("date").toLocalDate(),
                    rs.getTime("time").toLocalTime(),
                    rs.getString("status")
                );
                app.setPatientName(rs.getString("patient_name"));
                list.add(app);
            }
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    // search appointments by patient name (fuzzy search)
    public List<Appointment> searchByPatientName(Long doctorId, String keyword) {
        List<Appointment> list = new ArrayList<>();
        
        String sql = "SELECT a.*, u.username as patient_name " +
                     "FROM appointment a, user u " +
                     "WHERE a.patient_id = u.id AND a.doctor_id = ? " +
                     "AND u.username LIKE ? " +
                     "ORDER BY a.date DESC, a.time DESC";
        
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setLong(1, doctorId);
            ps.setString(2, "%" + keyword + "%");
            ResultSet rs = ps.executeQuery();
            
            while (rs.next()) {
                Appointment app = new Appointment(
                    rs.getLong("id"),
                    rs.getLong("patient_id"),
                    rs.getLong("doctor_id"),
                    rs.getDate("date").toLocalDate(),
                    rs.getTime("time").toLocalTime(),
                    rs.getString("status")
                );
                app.setPatientName(rs.getString("patient_name"));
                list.add(app);
            }
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
}