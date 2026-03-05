package Controller;

import Model.DBConnection;
import java.io.IOException;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.http.*;

public class AdminLoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String password = request.getParameter("password");

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(
                     "SELECT * FROM admin WHERE username=? AND password=?")) {

            ps.setString(1, username);
            ps.setString(2, password); // Ideally: hashed password

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                HttpSession session = request.getSession();
                session.setAttribute("admin", username);
                response.sendRedirect("admin_dashboard.jsp");
            } else {
                // Redirect back with error
                response.sendRedirect("admin_login.jsp?error=Invalid+username+or+password");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("admin_login.jsp?error=Server+Error");
        }
    }
}
