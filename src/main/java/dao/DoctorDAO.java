package dao;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import entity.Doctor;
import util.DBUtil;

public class DoctorDAO {

    //crate new
    public boolean save(Doctor doctor) {
        String sql = "INSERT INTO doctor (name, userId, departmentId, specialization) VALUES (?, ?, ?, ?)";
        
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            
            ps.setString(1, doctor.getName());
            ps.setLong(2, doctor.getUserId());
            ps.setLong(3, doctor.getDepartmentId());
            ps.setString(4, doctor.getSpecialization());
            
            int rows = ps.executeUpdate();
            
            if (rows > 0) {
                ResultSet rs = ps.getGeneratedKeys();
                if (rs.next()) {
                    doctor.setId(rs.getLong(1));
                }
                return true;
            }
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        
        return false;
    }
    
    // find all
    public List<Doctor> findAll() {
        List<Doctor> list = new ArrayList<>();
        String sql = "SELECT * FROM doctor ORDER BY id DESC";
        
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            
            while (rs.next()) {
                Doctor doctor = new Doctor();
                doctor.setId(rs.getLong("id"));
                doctor.setName(rs.getString("name"));
                doctor.setUserId(rs.getLong("userId"));
                doctor.setDepartmentId(rs.getLong("departmentId"));
                doctor.setSpecialization(rs.getString("specialization"));
                list.add(doctor);
            }
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        
        return list;
    }
    
    // find by id
    public Doctor findById(Long id) {
        String sql = "SELECT * FROM doctor WHERE id = ?";
        Doctor doctor = null;
        
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setLong(1, id);
            ResultSet rs = ps.executeQuery();
            
            if (rs.next()) {
                doctor = new Doctor();
                doctor.setId(rs.getLong("id"));
                doctor.setName(rs.getString("name"));
                doctor.setUserId(rs.getLong("userId"));
                doctor.setDepartmentId(rs.getLong("departmentId"));
                doctor.setSpecialization(rs.getString("specialization"));
            }
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        
        return doctor;
    }
    
    // search by name
    public List<Doctor> searchByName(String keyword) {
        List<Doctor> list = new ArrayList<>();
        String sql = "SELECT * FROM doctor WHERE name LIKE ? ORDER BY id DESC";
        
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setString(1, "%" + keyword + "%");
            ResultSet rs = ps.executeQuery();
            
            while (rs.next()) {
                Doctor doctor = new Doctor();
                doctor.setId(rs.getLong("id"));
                doctor.setName(rs.getString("name"));
                doctor.setUserId(rs.getLong("userId"));
                doctor.setDepartmentId(rs.getLong("departmentId"));
                doctor.setSpecialization(rs.getString("specialization"));
                list.add(doctor);
            }
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        
        return list;
    }
    
    //find by userid
    public Doctor findByUserId(Long userId) {
        String sql = "SELECT * FROM doctor WHERE userId = ?";
        Doctor doctor = null;
        
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setLong(1, userId);
            ResultSet rs = ps.executeQuery();
            
            if (rs.next()) {
                doctor = new Doctor();
                doctor.setId(rs.getLong("id"));
                doctor.setName(rs.getString("name"));
                doctor.setUserId(rs.getLong("userId"));
                doctor.setDepartmentId(rs.getLong("departmentId"));
                doctor.setSpecialization(rs.getString("specialization"));
            }
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        
        return doctor;
    }
    
    // update
    public boolean update(Doctor doctor) {
        String sql = "UPDATE doctor SET name = ?, userId = ?, departmentId = ?, specialization = ? WHERE id = ?";
        
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setString(1, doctor.getName());
            ps.setLong(2, doctor.getUserId());
            ps.setLong(3, doctor.getDepartmentId());
            ps.setString(4, doctor.getSpecialization());
            ps.setLong(5, doctor.getId());
            
            return ps.executeUpdate() > 0;
            
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    
    //delete
    public boolean delete(Long id) {
        String sql = "DELETE FROM doctor WHERE id = ?";
        
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setLong(1, id);
            return ps.executeUpdate() > 0;
            
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    
    //count
    public int countAll() {
        String sql = "SELECT COUNT(*) FROM doctor";
        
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
}