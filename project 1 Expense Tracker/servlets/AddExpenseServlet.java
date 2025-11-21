package com.expense.servlets;

import com.expense.dao.ExpenseDAO;
import com.expense.model.Expense;
import com.expense.model.User;
import com.expense.utils.DBConnection;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

@WebServlet("/add")
public class AddExpenseServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private ExpenseDAO dao = new ExpenseDAO();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        User u = (session != null) ? (User) session.getAttribute("user") : null;

        if (u == null) {
            // not logged in
            resp.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }

        // Debug: log session user info
        System.out.println("DEBUG: session user = " + u + ", userId = " + u.getId());

        // validate request parameters
        String title = req.getParameter("title");
        String category = req.getParameter("category");
        String amountStr = req.getParameter("amount");
        String dateStr = req.getParameter("exp_date");
        String note = req.getParameter("note");

        if (title == null || title.isBlank() ||
            amountStr == null || amountStr.isBlank() ||
            dateStr == null || dateStr.isBlank()) {

            resp.sendRedirect(req.getContextPath() + "/add.jsp?error=empty");
            return;
        }

        double amount;
        try {
            amount = Double.parseDouble(amountStr);
        } catch (NumberFormatException nfe) {
            resp.sendRedirect(req.getContextPath() + "/add.jsp?error=amount");
            return;
        }

        Date expDate;
        try {
            expDate = Date.valueOf(dateStr);
        } catch (IllegalArgumentException iae) {
            resp.sendRedirect(req.getContextPath() + "/add.jsp?error=date");
            return;
        }

        // Check that the user id exists in the users table (prevents FK error)
        boolean userExists = false;
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement("SELECT id FROM users WHERE id = ?")) {

            ps.setInt(1, u.getId());
            try (ResultSet rs = ps.executeQuery()) {
                userExists = rs.next();
            }
        } catch (SQLException se) {
            se.printStackTrace();
            throw new ServletException("Database error while validating user: " + se.getMessage(), se);
        }

        if (!userExists) {
            // session user id not present in DB — force logout / ask to login again
            System.err.println("ERROR: session user id " + u.getId() + " does not exist in users table.");
            session.invalidate();
            resp.sendRedirect(req.getContextPath() + "/login.jsp?error=no_user");
            return;
        }

        // Build expense object and save
        Expense e = new Expense();
        e.setUserId(u.getId());
        e.setTitle(title.trim());
        e.setCategory(category != null ? category.trim() : null);
        e.setAmount(amount);
        e.setExpDate(expDate);
        e.setNote(note != null ? note.trim() : null);

        try {
            dao.addExpense(e);
            // success -> redirect to view
            resp.sendRedirect(req.getContextPath() + "/view");
        } catch (SQLException sqlEx) {
            // if foreign key or other constraint error, send user-friendly message
            sqlEx.printStackTrace();
            String msg = sqlEx.getMessage() != null ? sqlEx.getMessage() : "Database error";
            // common FK message: "Cannot add or update a child row: a foreign key constraint fails"
            if (msg.toLowerCase().contains("foreign key") || msg.toLowerCase().contains("cannot add or update")) {
                resp.sendRedirect(req.getContextPath() + "/add.jsp?error=fk");
            } else {
                throw new ServletException("Error adding expense: " + msg, sqlEx);
            }
        } catch (Exception ex) {
            ex.printStackTrace();
            throw new ServletException("Error adding expense: " + ex.getMessage(), ex);
        }
    }
}
