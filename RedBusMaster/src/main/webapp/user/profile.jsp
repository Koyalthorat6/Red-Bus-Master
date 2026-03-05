<%@ page import="model.User" %>
<%
    User user = (User) session.getAttribute("user");
    if(user == null){
        response.sendRedirect("../login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
<title>My Profile</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<style>
    body {
        background: linear-gradient(135deg, #ff416c, #ff4b2b);
        min-height: 100vh;
    }
    .profile-card {
        border-radius: 15px;
    }
</style>
</head>

<body>

<div class="container mt-5">
<div class="card profile-card shadow p-4">

<h3 class="text-center text-danger mb-4">👤 My Profile</h3>

<% if(request.getParameter("success") != null){ %>
<div class="alert alert-success">Profile Updated Successfully!</div>
<% } %>

<form action="<%=request.getContextPath()%>/UpdateProfileServlet" method="post">

<div class="mb-3">
<label>Name</label>
<input type="text" name="name" class="form-control"
       value="<%= user.getName() %>" required>
</div>

<div class="mb-3">
<label>Email</label>
<input type="email" class="form-control"
       value="<%= user.getEmail() %>" disabled>
</div>

<div class="mb-3">
<label>Phone</label>
<input type="text" name="phone" class="form-control"
       value="<%= user.getPhone() %>" required>
</div>

<div class="mb-3">
<label>Password</label>
<input type="password" name="password" class="form-control"
       value="<%= user.getPassword() %>" required>
</div>

<button class="btn btn-danger w-100">Update Profile</button>

</form>

<a href="userDashboard.jsp" class="btn btn-light w-100 mt-3">
Back to Dashboard
</a>

</div>
</div>

</body>
</html>