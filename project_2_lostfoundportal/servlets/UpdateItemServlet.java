package servlets;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;
import model.Item;
import dao.ItemDAO;

@WebServlet("/update")
public class UpdateItemServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        Item item = new Item();
        item.setId(Integer.parseInt(req.getParameter("id")));
        item.setDescription(req.getParameter("description"));
        item.setContact(req.getParameter("contact"));

        new ItemDAO().updateItem(item);
        resp.sendRedirect("view");
    }
}