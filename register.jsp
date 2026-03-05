<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Register - Mahakal Restaurant</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="CSS/style.css">
</head>

<body>

<div class="d-flex justify-content-center align-items-center vh-100">
  <div class="col-md-4">

    <div class="shadow p-4 rounded bg-white">
      <h2 class="mb-4 text-center text-warning">Register</h2>

      <% if(request.getAttribute("error") != null) { %>
        <div class="alert alert-danger text-center">
          <%= request.getAttribute("error") %>
        </div>
      <% } else if(request.getAttribute("success") != null) { %>
        <div class="alert alert-success text-center">
          <%= request.getAttribute("success") %>
        </div>
      <% } %>

      <form action="<%=request.getContextPath()%>/register" method="post">
        <div class="mb-3">
          <input type="text" name="name" class="form-control" placeholder="Name" required>
        </div>

        <div class="mb-3">
          <input type="email" name="email" class="form-control" placeholder="Email" required>
        </div>

        <div class="mb-3">
          <input type="password" name="password" class="form-control" 
                 placeholder="Password (min 6 chars)" required pattern=".{6,}" title="Minimum 6 characters">
        </div>

        <button type="submit" class="btn btn-warning w-100 fw-bold">Register</button>
      </form>

      <p class="mt-3 text-center">
        Already have an account? <a href="login.jsp">Login here</a>
      </p>
    </div>

  </div>
</div>

</body>
</html>
