<%@ page contentType="text/html;charset=UTF-8" %>
<%
    int busId = (int) request.getAttribute("busId");
%>

<!DOCTYPE html>
<html>
<head>
<title>Confirm Booking</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<div class="container mt-5">
<div class="card p-4 shadow">
<h3 class="text-danger">Confirm Booking</h3>

<form action="<%=request.getContextPath()%>/BookBusServlet" method="post">

<input type="hidden" name="busId" value="<%= busId %>">

<label>Journey Date</label>
<input type="date" name="journeyDate" class="form-control mb-3" required>

<label>Seat Numbers (example: A1,A2)</label>
<input type="text" name="seats" class="form-control mb-3" required>

<label>Total Amount</label>
<input type="number" name="amount" class="form-control mb-3" required>

<button class="btn btn-danger w-100">Confirm Booking</button>

</form>
</div>
</div>

</body>
</html>