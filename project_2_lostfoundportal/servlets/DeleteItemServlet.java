package servlets;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;
import dao.ItemDAO;

@WebServlet("/delete")
public class DeleteItemServlet extends HttpServlet {
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        int id = Integer.parseInt(req.getParameter("id"));
        new ItemDAO().deleteItem(id);
        resp.sendRedirect("view");
    }
}