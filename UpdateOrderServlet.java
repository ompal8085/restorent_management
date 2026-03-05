package Controller;

import Model.OrderDAO;
import java.io.IOException;
import javax.servlet.*;
import javax.servlet.http.*;

public class UpdateOrderServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        try {
            int id = Integer.parseInt(req.getParameter("id"));
            String name = req.getParameter("name");
            String phone = req.getParameter("phone");
            String address = req.getParameter("address");
            String foodItem = req.getParameter("foodItem");

            boolean updated = OrderDAO.updateOrder(
                    id, name, phone, address, foodItem
            );

            if (updated) {
                res.sendRedirect("view_orders.jsp");
            } else {
                res.getWriter().println("Update failed");
            }

        } catch (Exception e) {
            e.printStackTrace();
            res.getWriter().println("Error: " + e.getMessage());
        }
    }
}
