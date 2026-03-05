<%@ page contentType="text/html;charset=UTF-8" %>

<%@ page import="model.User" %>
<%
    User user = (User) session.getAttribute("user");
    if(user == null){
        response.sendRedirect("../index.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
<title>User Dashboard</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
body {
    background: #f8f9fa;
}
.navbar {
    background-color: #d84e55;
}
.navbar-brand, .nav-link {
    color: white !important;
}
.card-hover:hover {
    transform: scale(1.05);
    transition: 0.3s;
}
</style>

</head>
<body>

<!-- NAVBAR -->
<nav class="navbar navbar-expand-lg">
<div class="container">
    <a class="navbar-brand fw-bold">🚌 RedBus Master</a>
    <div>
        <span class="text-white me-3">Welcome, <%= user.getName() %></span>
        <a href="../LogoutServlet" class="btn btn-light btn-sm">Logout</a>
    </div>
</div>
</nav>

<div class="container mt-5">

<h2 class="mb-4">Dashboard</h2>

<div class="row">

<div class="col-md-4">
<div class="card p-4 shadow card-hover text-center">
<h4>🔍 Search Buses</h4>
<p>Find buses between cities</p>
<a href="searchBus.jsp" class="btn btn-danger">Search</a>
</div>
</div>

<div class="col-md-4">
<div class="card p-4 shadow card-hover text-center">
<h4>🎫 My Bookings</h4>
<p>View your bookings</p>
<a href="MyBookings.jsp" class="btn btn-danger">View</a>
</div>
</div>

<div class="col-md-4">
<div class="card p-4 shadow card-hover text-center">
<h4>👤 Profile</h4>
<p>Manage account details</p>
<a href="profile.jsp" class="btn btn-danger">Edit</a>
</div>
</div>

</div>

</div>

</body>
</html>