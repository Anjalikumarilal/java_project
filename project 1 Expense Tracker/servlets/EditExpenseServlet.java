package com.expense.servlets;

import com.expense.dao.ExpenseDAO;
import com.expense.model.Expense;
import com.expense.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.Date;

@WebServlet("/edit")
public class EditExpenseServlet extends HttpServlet {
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

        int id = Integer.parseInt(req.getParameter("id"));

        try {
            Expense e = dao.getExpenseById(id);

            if (e == null || e.getUserId() != u.getId()) {
                resp.sendRedirect("view");
                return;
            }

            req.setAttribute("exp", e);
            req.getRequestDispatcher("editExpense.jsp").forward(req, resp);

        } catch (Exception ex) {
            throw new ServletException(ex);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        User u = (session != null) ? (User) session.getAttribute("user") : null;

        if (u == null) {
            resp.sendRedirect("login.jsp");
            return;
        }

        Expense e = new Expense();
        e.setId(Integer.parseInt(req.getParameter("id")));
        e.setUserId(u.getId());
        e.setTitle(req.getParameter("title"));
        e.setCategory(req.getParameter("category"));
        e.setAmount(Double.parseDouble(req.getParameter("amount")));
        e.setExpDate(Date.valueOf(req.getParameter("exp_date")));
        e.setNote(req.getParameter("note"));

        try {
            Expense original = dao.getExpenseById(e.getId());

            if (original == null || original.getUserId() != u.getId()) {
                resp.sendRedirect("view");
                return;
            }

            dao.updateExpense(e);
            resp.sendRedirect("view");

        } catch (Exception ex) {
            throw new ServletException(ex);
        }
    }
}
