<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="model.Bus" %>

<%
    List<Bus> buses = (List<Bus>) request.getAttribute("busList");
%>

<!DOCTYPE html>
<html>
<head>
<title>Bus Results</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
body {
    background-color: #f8f9fa;
}

.navbar {
    background-color: #d84e55;
}

.navbar-brand {
    color: white !important;
}

.bus-card {
    transition: 0.3s;
}

.bus-card:hover {
    transform: translateY(-5px);
}
</style>
</head>
<body>

<nav class="navbar">
<div class="container">
    <a class="navbar-brand fw-bold">🚌 RedBus Master</a>
</div>
</nav>

<div class="container mt-5">

<h3 class="mb-4">Available Buses</h3>

<%
if (buses == null || buses.isEmpty()) {
%>
    <div class="alert alert-danger">
        No buses found for selected route.
    </div>
<%
} else {
    for (Bus bus : buses) {
%>

<div class="card p-4 mb-3 shadow bus-card">
    <div class="row align-items-center">

        <div class="col-md-3">
            <h5><%= bus.getBusName() %></h5>
            <small><%= bus.getBusNumber() %></small>
        </div>

        <div class="col-md-3 text-center">
            <h6><%= bus.getDepartureTime() %></h6>
            <small><%= bus.getSource() %></small>
        </div>

        <div class="col-md-3 text-center">
            <h6><%= bus.getArrivalTime() %></h6>
            <small><%= bus.getDestination() %></small>
        </div>

        <div class="col-md-2 text-center">
            <h5 class="text-danger">₹ <%= bus.getPrice() %></h5>
        </div>

        <div class="col-md-1 text-center">
<a href="<%=request.getContextPath()%>/BookBusServlet?busId=<%= bus.getId() %>" 
   class="btn btn-danger btn-sm">Book</a>        </div>

    </div>
</div>

<%
    }
}
%>

</div>

</body>
</html>