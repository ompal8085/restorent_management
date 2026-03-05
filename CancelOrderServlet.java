package Controller;

import Model.DBConnection;
import java.io.*;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.http.*;

public class CancelOrderServlet extends HttpServlet {

 protected void doGet(HttpServletRequest req, HttpServletResponse res)
 throws ServletException, IOException {

  int id = Integer.parseInt(req.getParameter("id"));

  try(Connection con = DBConnection.getConnection();
      PreparedStatement ps =
       con.prepareStatement("DELETE FROM orders WHERE id=?")) {

    ps.setInt(1, id);
    ps.executeUpdate();

    res.sendRedirect("admin_orders.jsp");
  } catch(Exception e){
    throw new ServletException(e);
  }
 }
}
