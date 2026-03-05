package Controller;

import Model.DBConnection;
import java.io.IOException;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.http.*;

public class RegisterServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        String name = req.getParameter("name");
        String email = req.getParameter("email");
        String password = req.getParameter("password");

        try (Connection con = DBConnection.getConnection();
             PreparedStatement psCheck = con.prepareStatement(
                     "SELECT id FROM users WHERE email=?")) {

            psCheck.setString(1, email);
            ResultSet rs = psCheck.executeQuery();
            if (rs.next()) {
                req.setAttribute("error", "Email already registered");
                req.getRequestDispatcher("register.jsp").forward(req, res);
                return;
            }

            try (PreparedStatement psInsert = con.prepareStatement(
                    "INSERT INTO users(name,email,password) VALUES(?,?,?)")) {
                psInsert.setString(1, name);
                psInsert.setString(2, email);
                psInsert.setString(3, password);
                psInsert.executeUpdate();
            }

            res.sendRedirect(req.getContextPath() + "/login.jsp");

        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}
