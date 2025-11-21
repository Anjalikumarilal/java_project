package com.expense.servlets;

import com.expense.dao.UserDAO;
import com.expense.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private UserDAO dao = new UserDAO();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String name = req.getParameter("name");
        String email = req.getParameter("email");
        String password = req.getParameter("password");

        // ------------ BASIC INPUT VALIDATION ------------
        if (name == null || name.trim().isEmpty() ||
            email == null || email.trim().isEmpty() ||
            password == null || password.trim().isEmpty()) {

            resp.sendRedirect("register.jsp?error=empty");
            return;
        }

        if (password.length() < 4) {
            resp.sendRedirect("register.jsp?error=weakpass");
            return;
        }

        try {
            // ------------ CHECK DUPLICATE EMAIL ------------
            if (dao.emailExists(email)) {
                resp.sendRedirect("register.jsp?error=exists");
                return;
            }

            // ------------ CREATE USER OBJECT ------------
            User u = new User();
            u.setName(name.trim());
            u.setEmail(email.trim());
            u.setPassword(password);

            boolean registered = dao.register(u);

            if (!registered) {
                resp.sendRedirect("register.jsp?error=failed");
                return;
            }

            // ------------ AUTO LOGIN AFTER REGISTER ------------
            HttpSession session = req.getSession();
            session.setAttribute("user", u);

            // Redirect to dashboard
            resp.sendRedirect("dashboard.jsp");

        } catch (Exception ex) {
            ex.printStackTrace();
            throw new ServletException("Registration failed: " + ex.getMessage());
        }
    }
}
