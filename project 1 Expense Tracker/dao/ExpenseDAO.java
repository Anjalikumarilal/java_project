package com.expense.dao;

import com.expense.model.Expense;
import com.expense.utils.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ExpenseDAO {

    public void addExpense(Expense e) throws SQLException {
        String sql = "INSERT INTO expenses(user_id, title, category, amount, exp_date, note) VALUES (?, ?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setInt(1, e.getUserId());
            ps.setString(2, e.getTitle());
            ps.setString(3, e.getCategory());
            ps.setDouble(4, e.getAmount());
            ps.setDate(5, e.getExpDate());
            ps.setString(6, e.getNote());
            
            ps.executeUpdate();
        }
    }

    public List<Expense> getExpensesByUser(int userId) throws SQLException {
        List<Expense> list = new ArrayList<>();
        String sql = "SELECT * FROM expenses WHERE user_id = ? ORDER BY exp_date DESC";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Expense e = new Expense();
                    e.setId(rs.getInt("id"));
                    e.setUserId(rs.getInt("user_id"));
                    e.setTitle(rs.getString("title"));
                    e.setCategory(rs.getString("category"));
                    e.setAmount(rs.getDouble("amount"));
                    e.setExpDate(rs.getDate("exp_date"));
                    e.setNote(rs.getString("note"));
                    list.add(e);
                }
            }
        }
        return list;
    }

    public Expense getExpenseById(int id) throws SQLException {
        String sql = "SELECT * FROM expenses WHERE id = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setInt(1, id);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Expense e = new Expense();
                    e.setId(rs.getInt("id"));
                    e.setUserId(rs.getInt("user_id"));
                    e.setTitle(rs.getString("title"));
                    e.setCategory(rs.getString("category"));
                    e.setAmount(rs.getDouble("amount"));
                    e.setExpDate(rs.getDate("exp_date"));
                    e.setNote(rs.getString("note"));
                    return e;
                }
            }
        }
        return null;
    }

    public void updateExpense(Expense e) throws SQLException {
        String sql = "UPDATE expenses SET title=?, category=?, amount=?, exp_date=?, note=? WHERE id=?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setString(1, e.getTitle());
            ps.setString(2, e.getCategory());
            ps.setDouble(3, e.getAmount());
            ps.setDate(4, e.getExpDate());
            ps.setString(5, e.getNote());
            ps.setInt(6, e.getId());
            
            ps.executeUpdate();
        }
    }

    public void deleteExpense(int id) throws SQLException {
        String sql = "DELETE FROM expenses WHERE id=?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setInt(1, id);
            ps.executeUpdate();
        }
    }
}
