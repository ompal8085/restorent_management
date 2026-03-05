<%@ page import="java.sql.*" %>
<%@ page import="Model.DBConnection" %>

<%
    // ? Admin session check
    if (session.getAttribute("admin") == null) {
        response.sendRedirect("admin_login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Admin Orders</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<div class="container mt-4">

    <div class="d-flex justify-content-between align-items-center mb-3">
        <h2>All Orders</h2>
        <a href="adminLogout" class="btn btn-danger">Logout</a>
    </div>

    <table class="table table-bordered table-striped bg-white">
        <thead class="table-dark">
            <tr>
                <th>ID</th>
                <th>Name</th>
                <th>Food Item</th>
                <th>Status</th>
                <th>Action</th>
            </tr>
        </thead>

        <tbody>
        <%
            Connection con = null;
            Statement st = null;
            ResultSet rs = null;

            try {
                con = DBConnection.getConnection();
                st = con.createStatement();
                rs = st.executeQuery("SELECT * FROM orders ORDER BY id DESC");

                while (rs.next()) {
                    int id = rs.getInt("id");
                    String name = rs.getString("name");
                    String foodItem = rs.getString("foodItem"); // ? correct column
                    String status = rs.getString("status");
        %>
            <tr>
                <td><%= id %></td>
                <td><%= name %></td>
                <td><%= foodItem %></td>

                <td>
                    <% if ("PENDING".equalsIgnoreCase(status)) { %>
                        <span class="badge bg-warning text-dark">Pending</span>
                    <% } else if ("Delivered".equalsIgnoreCase(status)) { %>
                        <span class="badge bg-success">Delivered</span>
                    <% } else { %>
                        <%= status %>
                    <% } %>
                </td>
<td>
<% if ("PENDING".equalsIgnoreCase(status)) { %>

    <!-- Admin confirms order -->
    <a href="updateStatus?id=<%=id%>&status=CONFIRMED"
       class="btn btn-success btn-sm">
       Confirm
    </a>

<% } else if ("CONFIRMED".equalsIgnoreCase(status)) { %>

    <!-- Admin delivers order -->
    <a href="updateStatus?id=<%=id%>&status=DELIVERED"
       class="btn btn-primary btn-sm">
       Deliver
    </a>

<% } else if ("CANCEL_REQUESTED".equalsIgnoreCase(status)) { %>

    <!-- Admin approves cancel -->
    <a href="updateStatus?id=<%=id%>&status=CANCELLED"
       class="btn btn-danger btn-sm">
       Approve Cancel
    </a>

<% } else { %>

    <span class="badge bg-secondary"><%= status %></span>

<% } %>
</td>

              
            </tr>
        <%
                }
            } catch (Exception e) {
                e.printStackTrace();
        %>
            <tr>
                <td colspan="5" class="text-center text-danger">
                    Error fetching orders!
                </td>
            </tr>
        <%
            } finally {
                if (rs != null) rs.close();
                if (st != null) st.close();
                if (con != null) con.close();
            }
        %>
        </tbody>
    </table>

</div>

</body>
</html>
