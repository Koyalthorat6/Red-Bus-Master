<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<title>User Login</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-dark">

<div class="container mt-5">
<div class="card p-4 shadow-lg">
<h3 class="text-center text-danger">Login</h3>

<form action="<%=request.getContextPath()%>/LoginServlet" method="post">
    <input type="email" name="email" class="form-control mb-3" placeholder="Email" required>
    <input type="password" name="password" class="form-control mb-3" placeholder="Password" required>
    <button class="btn btn-danger w-100">Login</button>
</form>

<a href="userRegister.jsp" class="d-block text-center mt-3">Create new account</a>
</div>
</div>

</body>
</html>