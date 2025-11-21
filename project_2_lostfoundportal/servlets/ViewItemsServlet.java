package servlets;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;

import dao.ItemDAO;

@WebServlet("/view")
public class ViewItemsServlet extends HttpServlet {
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws IOException, ServletException {
        req.setAttribute("items", new ItemDAO().getAllItems());
        req.getRequestDispatcher("view-items.jsp").forward(req, resp);
    }
}