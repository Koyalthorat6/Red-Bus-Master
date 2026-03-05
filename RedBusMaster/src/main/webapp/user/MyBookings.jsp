<%@ page import="java.util.*" %>
<%@ page import="dao.BookingDAO" %>
<%@ page import="model.Booking" %>
<%@ page import="model.User" %>

<%
    User user = (User) session.getAttribute("user");
    if(user == null){
        response.sendRedirect("../login.jsp");
        return;
    }

    List<Booking> bookings = BookingDAO.getUserBookings(user.getId());
%>

<!DOCTYPE html>
<html>
<head>
<title>My Bookings</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body class="bg-light">

<div class="container mt-5">

<h2 class="text-danger mb-4">🎫 My Bookings</h2>

<table class="table table-bordered table-striped shadow">

<thead class="table-dark">
<tr>
<th>ID</th>
<th>Bus ID</th>
<th>Date</th>
<th>Seats</th>
<th>Amount</th>
<th>Status</th>
<th>Action</th>
</tr>
</thead>

<tbody>
<%
    for(Booking b : bookings){
%>
<tr>
<td><%= b.getId() %></td>
<td><%= b.getBusId() %></td>
<td><%= b.getJourneyDate() %></td>
<td><%= b.getSeatNumbers() %></td>
<td>₹ <%= b.getTotalAmount() %></td>
<td>
    <% if("CONFIRMED".equals(b.getBookingStatus())){ %>
        <span class="badge bg-success">CONFIRMED</span>
    <% } else { %>
        <span class="badge bg-danger">CANCELLED</span>
    <% } %>
</td>

<td>
<% if("CONFIRMED".equals(b.getBookingStatus())){ %>
    <a href="<%=request.getContextPath()%>/CancelBookingServlet?id=<%= b.getId() %>" 
       class="btn btn-sm btn-danger"
       onclick="return confirm('Are you sure to cancel?')">
       Cancel
    </a>
<% } else { %>
    -
<% } %>
</td>

</tr>
<%
    }
%>
</tbody>

</table>

<a href="userDashboard.jsp" class="btn btn-secondary mt-3">Back to Dashboard</a>

</div>

</body>
</html>