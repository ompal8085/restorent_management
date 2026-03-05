<%@ page import="java.sql.*, Model.DBConnection" %>
<%
if(session.getAttribute("admin")==null){
 response.sendRedirect("admin_login.jsp");
 return;
}

int total = 0, delivered = 0, pending = 0;
Connection con = null;
Statement st1 = null, st2 = null, st3 = null;
ResultSet rs1 = null, rs2 = null, rs3 = null;

try {
    con = DBConnection.getConnection();
    st1 = con.createStatement();
    rs1 = st1.executeQuery("SELECT COUNT(*) FROM orders");
    if(rs1.next()) total = rs1.getInt(1);

    st2 = con.createStatement();
    rs2 = st2.executeQuery("SELECT COUNT(*) FROM orders WHERE status='Delivered'");
    if(rs2.next()) delivered = rs2.getInt(1);

    st3 = con.createStatement();
    rs3 = st3.executeQuery("SELECT COUNT(*) FROM orders WHERE status='Pending'");
    if(rs3.next()) pending = rs3.getInt(1);

} catch(Exception e) {
    e.printStackTrace();
} finally {
    try { if(rs1!=null) rs1.close(); } catch(Exception e){}
    try { if(rs2!=null) rs2.close(); } catch(Exception e){}
    try { if(rs3!=null) rs3.close(); } catch(Exception e){}
    try { if(st1!=null) st1.close(); } catch(Exception e){}
    try { if(st2!=null) st2.close(); } catch(Exception e){}
    try { if(st3!=null) st3.close(); } catch(Exception e){}
    try { if(con!=null) con.close(); } catch(Exception e){}
}
%>

<!DOCTYPE html>
<html>
<head>
<title>Admin Dashboard</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body class="bg-light">
<div class="container mt-5">

<div class="d-flex justify-content-between mb-4">
<h2>? Admin Dashboard</h2>
<a href="AdminLogoutServlet" class="btn btn-danger">Logout</a>
</div>

<div class="row g-4">

<div class="col-md-4">
<div class="card shadow text-center p-4">
<h5>Total Orders</h5>
<h2 class="text-primary"><%= total %></h2>
</div>
</div>

<div class="col-md-4">
<div class="card shadow text-center p-4">
<h5>Delivered Orders</h5>
<h2 class="text-success"><%= delivered %></h2>
</div>
</div>

<div class="col-md-4">
<div class="card shadow text-center p-4">
<h5>Pending Orders</h5>
<h2 class="text-warning"><%= pending %></h2>
</div>
</div>

</div>

<div class="mt-4">
<a href="admin_orders.jsp" class="btn btn-primary">
View All Orders
</a>
</div>

</div>
</body>
</html>
