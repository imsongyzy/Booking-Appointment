package dao;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import entity.Department;
import util.DBUtil;

public class DepartmentDAO {

    // CREATE
    public boolean save(Department department) {
        String sql = "INSERT INTO department (name, description) VALUES (?, ?)";
        
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            
            ps.setString(1, department.getName());
            ps.setString(2, department.getDescription());
            
            int rows = ps.executeUpdate();
            
            if (rows > 0) {
                ResultSet rs = ps.getGeneratedKeys();
                if (rs.next()) {
                    department.setId(rs.getLong(1));
                }
                return true;
            }
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        
        return false;
    }
    
    //find all
    public List<Department> findAll() {
        List<Department> list = new ArrayList<>();
        String sql = "SELECT * FROM department ORDER BY id DESC";
        
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            
            while (rs.next()) {
                Department department = new Department();
                department.setId(rs.getLong("id"));
                department.setName(rs.getString("name"));
                department.setDescription(rs.getString("description"));
                list.add(department);
            }
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        
        return list;
    }
    
    //find by id
    public Department findById(Long id) {
        String sql = "SELECT * FROM department WHERE id = ?";
        Department department = null;
        
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setLong(1, id);
            ResultSet rs = ps.executeQuery();
            
            if (rs.next()) {
                department = new Department();
                department.setId(rs.getLong("id"));
                department.setName(rs.getString("name"));
                department.setDescription(rs.getString("description"));
            }
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        
        return department;
    }
    
    //serach by name
    public List<Department> searchByName(String keyword) {
    	
        List<Department> list = new ArrayList<>();
        
        String sql = "SELECT * FROM department WHERE name LIKE ? ORDER BY id DESC";
        
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setString(1, "%" + keyword + "%");
            ResultSet rs = ps.executeQuery();
            
            while (rs.next()) {
                Department department = new Department();
                department.setId(rs.getLong("id"));
                department.setName(rs.getString("name"));
                department.setDescription(rs.getString("description"));
                list.add(department);
            }
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        
        return list;
    }
    
    // update
    public boolean update(Department department) {
        String sql = "UPDATE department SET name = ?, description = ? WHERE id = ?";
        
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setString(1, department.getName());
            ps.setString(2, department.getDescription());
            ps.setLong(3, department.getId());
            
            return ps.executeUpdate() > 0;
            
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    
    // delete
    public boolean delete(Long id) {
        String sql = "DELETE FROM department WHERE id = ?";
        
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
        String sql = "SELECT COUNT(*) FROM department";
        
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