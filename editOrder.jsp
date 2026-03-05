<%@ page import="Model.OrderDAO, Model.Order" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<%
    String idStr = request.getParameter("id");
    if (idStr == null) {
        response.sendRedirect("view_orders.jsp");
        return;
    }

    int id;
    try {
        id = Integer.parseInt(idStr);
    } catch (NumberFormatException e) {
        response.sendRedirect("view_orders.jsp");
        return;
    }

    Order o = null;
    try {
        o = OrderDAO.getOrderById(id);
    } catch (Exception e) {
        e.printStackTrace();
    }

    if (o == null) {
        response.sendRedirect("view_orders.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Edit Order</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<div class="container mt-5">
    <div class="card shadow p-4">
        <h2 class="mb-4 text-center">Edit Order</h2>

        <form action="UpdateStatus" method="post">
            <input type="hidden" name="id" value="<%= o.getId() %>">

            <div class="mb-3">
                <label class="form-label">Name</label>
                <input type="text" name="name" class="form-control" value="<%= o.getName() %>" required>
            </div>

            <div class="mb-3">
                <label class="form-label">Phone</label>
                <input type="text" name="phone" class="form-control" value="<%= o.getPhone() %>" required>
            </div>

            <div class="mb-3">
                <label class="form-label">Address</label>
                <textarea name="address" class="form-control" rows="3" required><%= o.getAddress() %></textarea>
            </div>

            <div class="mb-3">
                <label class="form-label">Food Item</label>
                <input type="text" name="foodItem" class="form-control" value="<%= o.getFoodItem() %>" required>
            </div>

            <button type="submit" class="btn btn-warning w-100">Update Order</button>
        </form>
    </div>
</div>
</body>
</html>
