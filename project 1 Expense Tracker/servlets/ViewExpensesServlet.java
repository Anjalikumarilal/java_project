package com.expense.servlets;

import com.expense.dao.ExpenseDAO;
import com.expense.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/view")
public class ViewExpensesServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private ExpenseDAO dao = new ExpenseDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        User u = (session != null) ? (User) session.getAttribute("user") : null;

        if (u == null) {
            resp.sendRedirect("login.jsp");
            return;
        }

        try {
            req.setAttribute("expenses", dao.getExpensesByUser(u.getId()));
            req.getRequestDispatcher("viewExpense.jsp").forward(req, resp);
        } catch (Exception ex) {
            throw new ServletException(ex);
        }
    }
}
