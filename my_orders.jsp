<%@ page import="java.sql.*,Model.DBConnection" %>

<table border="1">
<tr>
 <th>ID</th><th>Food</th><th>Status</th><th>Action</th>
</tr>

<%
Connection con = DBConnection.getConnection();

PreparedStatement ps =
 con.prepareStatement("SELECT * FROM orders WHERE phone=?");

ps.setString(1, request.getParameter("phone"));

ResultSet rs = ps.executeQuery();

while(rs.next()){
 String status = rs.getString("status");
%>

<tr>
 <td><%= rs.getInt("id") %></td>
 <td><%= rs.getString("foodItem") %></td>
 <td><%= status %></td>

 <td>
 <% if("Pending".equalsIgnoreCase(status)) { %>
   <a href="CancelRequestServlet?id=<%=rs.getInt("id")%>">
    Request Cancel
   </a>
 <% } %>
 </td>
</tr>

<% } %>
</table>
