package Controller;

import Model.DBConnection;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class DeleteOrderServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

       String idStr = request.getParameter("id");

if (idStr == null) {
    response.getWriter().println("Order ID missing");
    return;
}

int id;
try {
    id = Integer.parseInt(idStr);  // safe parse
} catch(NumberFormatException e) {
    response.getWriter().println("Invalid Order ID"); // agar id number nahi hai
    return;
}


        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps =
                 con.prepareStatement("DELETE FROM orders WHERE id=?")) {

            ps.setInt(1, id);
            ps.executeUpdate();

            // redirect back to orders page
            response.sendRedirect(request.getContextPath() + "/view_orders.jsp");

        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}
