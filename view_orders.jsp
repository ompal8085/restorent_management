<%@ page import="java.sql.*,Model.DBConnection" %>

<h2>All Orders</h2>

<table border="1" width="100%">
<tr>
 <th>ID</th>
 <th>Name</th>
 <th>Phone</th>
 <th>Address</th>
 <th>Food Item</th>
 <th>Status</th>
 <th>Actions</th>
</tr>

<%
Connection con = DBConnection.getConnection();

PreparedStatement ps =
 con.prepareStatement("SELECT * FROM orders");

ResultSet rs = ps.executeQuery();

while(rs.next()){
 String status = rs.getString("status");
%>

<tr>
 <td><%= rs.getInt("id") %></td>
 <td><%= rs.getString("name") %></td>
 <td><%= rs.getString("phone") %></td>
 <td><%= rs.getString("address") %></td>
 <td><%= rs.getString("foodItem") %></td>
 <td><%= status %></td>

 <td>
   <a href="editOrder.jsp?id=<%=rs.getInt("id")%>">Edit</a> |
   <a href="DeleteOrderServlet?id=<%=rs.getInt("id")%>"
      onclick="return confirm('Are you sure?')">Delete</a>
 </td>
</tr>

<% } %>
</table>
