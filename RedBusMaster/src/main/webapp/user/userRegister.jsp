<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<title>User Register</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-danger bg-gradient">

<div class="container mt-5">
<div class="card p-4 shadow-lg">
<h3 class="text-center text-danger">Create Account</h3>

<form action="<%=request.getContextPath()%>/RegisterServlet" method="post">
    <input type="text" name="name" class="form-control mb-3" placeholder="Full Name" required>
    <input type="email" name="email" class="form-control mb-3" placeholder="Email" required>
    <input type="password" name="password" class="form-control mb-3" placeholder="Password" required>
    <input type="text" name="phone" class="form-control mb-3" placeholder="Phone" required>
    <button class="btn btn-danger w-100">Register</button>
</form>

<a href="userLogin.jsp" class="d-block text-center mt-3">Already have account?</a>
</div>
</div>

</body>
</html>