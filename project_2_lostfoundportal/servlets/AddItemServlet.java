package servlets;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;

import dao.ItemDAO;
import model.Item;

@WebServlet("/add")
public class AddItemServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        Item item = new Item();
        item.setType(req.getParameter("type"));
        item.setItemName(req.getParameter("item_name"));
        item.setDescription(req.getParameter("description"));
        item.setLocation(req.getParameter("location"));
        item.setContact(req.getParameter("contact"));

        new ItemDAO().addItem(item);
        resp.sendRedirect("view");
    }
}