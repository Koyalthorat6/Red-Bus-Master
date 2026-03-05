<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<title>Search Buses</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<div class="container mt-5">
<div class="card p-4 shadow">
<h3 class="text-center text-danger">Search Buses</h3>

<form action="<%=request.getContextPath()%>/SearchBusServlet" method="post">
<div class="row">
    <div class="col-md-4">
        <input type="text" name="source" class="form-control" placeholder="From" required>
    </div>
    <div class="col-md-4">
        <input type="text" name="destination" class="form-control" placeholder="To" required>
    </div>
    <div class="col-md-4">
        <button class="btn btn-danger w-100">Search</button>
    </div>
</div>
</form>

</div>
</div>

</body>
</html>