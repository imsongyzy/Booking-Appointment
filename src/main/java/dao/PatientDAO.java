package dao;

import java.sql.*;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;
import entity.Patient;
import util.DBUtil;

public class PatientDAO {

    // create
	public boolean save(Patient patient) {
	    String sql = "INSERT INTO patient (user_id, name, email, phone, address, gender, age, bloodGroup, registrationDate, dob) "
	               + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
	    
	    try (Connection con = DBUtil.getConnection();
	         PreparedStatement ps = con.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
	        
	        ps.setLong(1, patient.getUserId());
	        ps.setString(2, patient.getName());
	        ps.setString(3, patient.getEmail());
	        ps.setString(4, patient.getPhone());
	        ps.setString(5, patient.getAddress());
	        ps.setString(6, patient.getGender());
	        ps.setInt(7, patient.getAge());
	        ps.setString(8, patient.getBloodGroup());
	        
	        java.sql.Date sqlRegDate = null;
	        if (patient.getRegistrationDate() != null) {
	            sqlRegDate = java.sql.Date.valueOf(patient.getRegistrationDate());
	        } else {
	            sqlRegDate = java.sql.Date.valueOf(java.time.LocalDate.now());
	        }
	        ps.setDate(9, sqlRegDate);
	        
	        java.sql.Date sqlDob = null;
	        if (patient.getDob() != null) {
	            sqlDob = java.sql.Date.valueOf(patient.getDob());
	        }
	        ps.setDate(10, sqlDob);
	        
	        int rows = ps.executeUpdate();
	        
	        if (rows > 0) {
	            ResultSet rs = ps.getGeneratedKeys();
	            if (rs.next()) {
	                patient.setId(rs.getLong(1));
	            }
	            return true;
	        }
	        
	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	    
	    return false;
	}
    
   //find by id
    public Patient findById(Long id) {
        String sql = "SELECT * FROM patient WHERE id = ?";
        Patient patient = null;
        
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setLong(1, id);
            ResultSet rs = ps.executeQuery();
            
            if (rs.next()) {
                patient = new Patient();
                patient.setId(rs.getLong("id"));
                patient.setName(rs.getString("name"));
                patient.setGender(rs.getString("gender"));
                patient.setAge(rs.getInt("age"));
                patient.setAddress(rs.getString("address"));
                patient.setPhone(rs.getString("phone"));
                patient.setEmail(rs.getString("email"));
                
                Date regDate = rs.getDate("registrationDate");
                if (regDate != null) {
                    patient.setRegistrationDate(regDate.toLocalDate());
                }
                
                patient.setBloodGroup(rs.getString("bloodGroup"));
                
                Date dobDate = rs.getDate("dob");
                if (dobDate != null) {
                    patient.setDob(dobDate.toLocalDate());
                }
            }
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        
        return patient;
    }
    
    // find all 
    public List<Patient> findAll() {
        List<Patient> list = new ArrayList<>();
        String sql = "SELECT * FROM patient ORDER BY id DESC";
        
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            
            while (rs.next()) {
                Patient patient = new Patient();
                patient.setId(rs.getLong("id"));
                patient.setName(rs.getString("name"));
                patient.setGender(rs.getString("gender"));
                patient.setAge(rs.getInt("age"));
                patient.setAddress(rs.getString("address"));
                patient.setPhone(rs.getString("phone"));
                patient.setEmail(rs.getString("email"));
                
                Date regDate = rs.getDate("registrationDate");
                if (regDate != null) {
                    patient.setRegistrationDate(regDate.toLocalDate());
                }
                
                patient.setBloodGroup(rs.getString("bloodGroup"));
                
                Date dobDate = rs.getDate("dob");
                if (dobDate != null) {
                    patient.setDob(dobDate.toLocalDate());
                }
                
                list.add(patient);
            }
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        
        return list;
    }
    
    //serach by name
    public List<Patient> searchByName(String keyword) {
        List<Patient> list = new ArrayList<>();
        String sql = "SELECT * FROM patient WHERE name LIKE ? ORDER BY id DESC";
        
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setString(1, "%" + keyword + "%");
            ResultSet rs = ps.executeQuery();
            
            while (rs.next()) {
                Patient patient = new Patient();
                patient.setId(rs.getLong("id"));
                patient.setName(rs.getString("name"));
                patient.setGender(rs.getString("gender"));
                patient.setAge(rs.getInt("age"));
                patient.setAddress(rs.getString("address"));
                patient.setPhone(rs.getString("phone"));
                patient.setEmail(rs.getString("email"));
                
                Date regDate = rs.getDate("registrationDate");
                if (regDate != null) {
                    patient.setRegistrationDate(regDate.toLocalDate());
                }
                
                patient.setBloodGroup(rs.getString("bloodGroup"));
                
                Date dobDate = rs.getDate("dob");
                if (dobDate != null) {
                    patient.setDob(dobDate.toLocalDate());
                }
                
                list.add(patient);
            }
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        
        return list;
    }
    
    // update
    public boolean update(Patient patient) {
        String sql = "UPDATE patient SET name = ?, gender = ?, age = ?, address = ?, " +
                     "phone = ?, email = ?, registrationDate = ?, bloodGroup = ?, dob = ? " +
                     "WHERE id = ?";
        
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setString(1, patient.getName());
            ps.setString(2, patient.getGender());
            ps.setInt(3, patient.getAge());
            ps.setString(4, patient.getAddress());
            ps.setString(5, patient.getPhone());
            ps.setString(6, patient.getEmail());
            ps.setDate(7, Date.valueOf(patient.getRegistrationDate()));
            ps.setString(8, patient.getBloodGroup());
            ps.setDate(9, Date.valueOf(patient.getDob()));
            ps.setLong(10, patient.getId());
            
            return ps.executeUpdate() > 0;
            
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    
    // delete
    public boolean delete(Long id) {
        String sql = "DELETE FROM patient WHERE id = ?";
        
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setLong(1, id);
            return ps.executeUpdate() > 0;
            
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    
    // count
    public int countAll() {
        String sql = "SELECT COUNT(*) FROM patient";
        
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
    
 // find by userID
    public Patient findByUserId(Long userId) {
        String sql = "SELECT * FROM patient WHERE user_id = ?";
        Patient patient = null;
        
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setLong(1, userId);
            ResultSet rs = ps.executeQuery();
            
            if (rs.next()) {
                patient = new Patient();
                patient.setId(rs.getLong("id"));
                patient.setUserId(rs.getLong("user_id"));
                patient.setName(rs.getString("name"));
                patient.setGender(rs.getString("gender"));
                patient.setAge(rs.getInt("age"));
                patient.setAddress(rs.getString("address"));
                patient.setPhone(rs.getString("phone"));
                patient.setEmail(rs.getString("email"));
                
                Date regDate = rs.getDate("registrationDate");
                if (regDate != null) {
                    patient.setRegistrationDate(regDate.toLocalDate());
                }
                
                patient.setBloodGroup(rs.getString("bloodGroup"));
                
                Date dobDate = rs.getDate("dob");
                if (dobDate != null) {
                    patient.setDob(dobDate.toLocalDate());
                }
            }
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        
        return patient;
    }
}