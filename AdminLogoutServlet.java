package Controller;

import java.io.IOException;
import javax.servlet.*;
import javax.servlet.http.*;

public class AdminLogoutServlet extends HttpServlet {

 protected void doGet(HttpServletRequest request, HttpServletResponse response)
 throws ServletException, IOException {

  HttpSession session = request.getSession(false);
  if(session != null){
    session.invalidate();
  }

  response.sendRedirect("admin_login.jsp");
 }
}
