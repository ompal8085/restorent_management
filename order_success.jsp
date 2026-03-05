<%@ page contentType="text/html;charset=UTF-8" %>
<%
    String orderId = request.getParameter("orderId");
    if(orderId == null || orderId.isEmpty()){
        orderId = "N/A";
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Order Success</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<div class="container mt-5">
    <div class="alert alert-success text-center shadow p-5 rounded">

        <h2>🎉 Order Confirmed!</h2>

        <p class="fs-5 mt-3">
            Your Order ID:
            <b style="color:green;"><%= orderId %></b>
        </p>

        <p>Please save this Order ID for reference.</p>
        <p class="mt-2">We will contact you soon.</p>

        <div class="mt-4">
            <a href="index.jsp" class="btn btn-primary me-2">Back to Home</a>
            <a href="view_orders.jsp" class="btn btn-success">View My Orders</a>
        </div>

    </div>
</div>

</body>
</html>
