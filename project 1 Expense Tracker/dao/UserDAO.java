package com.expense.dao;

import com.expense.model.User;
import com.expense.utils.DBConnection;

import java.sql.*;

public class UserDAO {

    // LOGIN USER
 
    public User login(String email, String password) throws SQLException {
        String sql = "SELECT * FROM users WHERE email = ? AND password = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, email);
            ps.setString(2, password);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    User u = new User();
                    u.setId(rs.getInt("id"));
                    u.setName(rs.getString("name"));
                    u.setEmail(rs.getString("email"));
                    return u;  // password not needed to store in session
                }
            }
        }
        return null;
    }

    // CHECK IF EMAIL EXISTS

    public boolean emailExists(String email) throws SQLException {
        String sql = "SELECT id FROM users WHERE email = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, email);

            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();  // true = email exists
            }
        }
    }

    // REGISTER USER
  
    public boolean register(User user) throws SQLException {

        // Step 1 → Check duplicate email
        if (emailExists(user.getEmail())) {
            return false;
        }

        String sql = "INSERT INTO users(name, email, password) VALUES (?, ?, ?)";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {

            ps.setString(1, user.getName());
            ps.setString(2, user.getEmail());
            ps.setString(3, user.getPassword());  // plain password for now

            int rows = ps.executeUpdate();
            if (rows == 0) {
                return false;
            }

            // Get generated ID
            try (ResultSet rs = ps.getGeneratedKeys()) {
                if (rs.next()) {
                    user.setId(rs.getInt(1));
                }
            }
        }

        return true;
    }
}
