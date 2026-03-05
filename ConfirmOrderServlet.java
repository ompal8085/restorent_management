package Controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import javax.servlet.*;
import javax.servlet.http.*;
import Model.DBConnection;

public class ConfirmOrderServlet extends HttpServlet {

 protected void doGet(HttpServletRequest req, HttpServletResponse resp)
 throws ServletException, IOException {

  int id = Integer.parseInt(req.getParameter("id"));

  try {
   Connection con = DBConnection.getConnection();
   PreparedStatement ps =
     con.prepareStatement("UPDATE orders SET status=? WHERE id=?");

   ps.setString(1, "CONFIRMED");
   ps.setInt(2, id);

   ps.executeUpdate();
   con.close();

   resp.sendRedirect("adminOrders.jsp");

  } catch(Exception e) {
   e.printStackTrace();
  }
 }
}
