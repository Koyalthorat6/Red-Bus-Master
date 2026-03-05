<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<title>RedBus Master</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;600&display=swap" rel="stylesheet">

<style>
body {
    font-family: 'Poppins', sans-serif;
}

/* Navbar */
.navbar {
    background-color: #d84e55;
}
.navbar-brand, .nav-link {
    color: white !important;
    font-weight: 500;
}

/* Hero Section */
.hero {
    background: linear-gradient(rgba(0,0,0,0.6), rgba(0,0,0,0.6)),
    url('https://images.unsplash.com/photo-1544620347-c4fd4a3d5957');
    background-size: cover;
    background-position: center;
    height: 85vh;
    display: flex;
    align-items: center;
    justify-content: center;
    color: white;
    text-align: center;
}

/* Search Box */
.search-box {
    background: white;
    padding: 25px;
    border-radius: 15px;
    box-shadow: 0px 10px 30px rgba(0,0,0,0.3);
}

/* Reviews */
.review-card {
    transition: 0.3s;
}
.review-card:hover {
    transform: translateY(-10px);
}

/* Footer */
footer {
    background: #222;
    color: white;
    padding: 30px 0;
}
</style>
</head>
<body>

<!-- NAVBAR -->
<nav class="navbar navbar-expand-lg">
  <div class="container">
    <a class="navbar-brand fw-bold" href="#">🚌 RedBus Master</a>

    <div>
      <a href="user/userLogin.jsp" class="btn btn-light me-2">Login</a>
      <a href="user/userRegister.jsp" class="btn btn-dark">Register</a>
    </div>
  </div>
</nav>

<!-- HERO -->
<section class="hero">
<div>
    <h1 class="display-4 fw-bold">India’s No.1 Bus Booking Platform</h1>
    <p class="lead">Book your tickets in seconds</p>

    <div class="search-box mt-4">
        <form action="#">
            <div class="row g-2">
                <div class="col-md-3">
                    <input type="text" class="form-control" placeholder="From">
                </div>
                <div class="col-md-3">
                    <input type="text" class="form-control" placeholder="To">
                </div>
                <div class="col-md-3">
                    <input type="date" class="form-control">
                </div>
                <div class="col-md-3">
                    <button class="btn btn-danger w-100">Search Bus</button>
                </div>
            </div>
        </form>
    </div>
</div>
</section>

<!-- REVIEWS -->
<section class="container my-5">
<h2 class="text-center mb-4">What Our Customers Say</h2>
<div class="row">

<div class="col-md-4">
<div class="card p-3 review-card shadow">
<h5>⭐⭐⭐⭐⭐</h5>
<p>Very smooth booking experience!</p>
<b>- Rahul, Pune</b>
</div>
</div>

<div class="col-md-4">
<div class="card p-3 review-card shadow">
<h5>⭐⭐⭐⭐⭐</h5>
<p>Best bus booking website I have used.</p>
<b>- Priya, Mumbai</b>
</div>
</div>

<div class="col-md-4">
<div class="card p-3 review-card shadow">
<h5>⭐⭐⭐⭐</h5>
<p>Easy payment and instant confirmation.</p>
<b>- Amit, Delhi</b>
</div>
</div>

</div>
</section>

<!-- FOOTER -->
<footer class="text-center">
<div class="container">
<p>© 2026 RedBus Master | Designed by Koyal 💻</p>
<p>Email: support@redbusmaster.com</p>
</div>
</footer>

</body>
</html>