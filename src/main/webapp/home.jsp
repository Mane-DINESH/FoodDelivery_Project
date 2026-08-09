<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@page import="dao.FoodDAO"%>
<%@page import="model.Food"%>
<%@page import="java.util.List"%>
<%@ page session="true" %>

<%
String userName = (String) session.getAttribute("userName");

if(userName == null){
    response.sendRedirect("home.jsp");
    return;
}
%>


<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>FoodExpress | Food Delivered Fast</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
<link rel="preconnect" href="https://fonts.googleapis.com">
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800;900&display=swap" rel="stylesheet">

<style>
:root{
    --primary:#e53935;
    --primary-dark:#c62828;
    --primary-light:#fdeceb;
    --ink:#1f2430;
    --muted:#8a90a2;
    --bg:#f6f7fb;
    --border:#eef0f6;
    --gold:#ffc107;
}

*{ box-sizing:border-box; }

body{
    background:var(--bg);
    font-family:'Inter',-apple-system,BlinkMacSystemFont,'Segoe UI',sans-serif;
    color:var(--ink);
}

/* ---- Navbar ---- */
.navbar{
    background:linear-gradient(135deg,var(--primary-dark),var(--primary)) !important;
    padding:12px 0;
}
.navbar .nav-link{
    font-weight:500;
    font-size:14.5px;
    display:flex;
    align-items:center;
    gap:6px;
    padding:8px 14px !important;
    border-radius:8px;
    transition:.2s;
}
.navbar .nav-link:hover, .navbar .nav-link.active{
    background:rgba(255,255,255,.15);
}
.navbar-brand img{ border-radius:6px; }

/* ---- Hero ---- */
.hero{
    position:relative;
    background:
        linear-gradient(120deg, rgba(198,40,40,.82), rgba(20,20,43,.55)),
        url("https://images.unsplash.com/photo-1504674900247-0877df9cc836?auto=format&fit=crop&w=1600&q=80");
    background-size:cover;
    background-position:center;
    min-height:78vh;
    color:#fff;
    display:flex;
    align-items:center;
}

.hero-content{
    max-width:640px;
}

.hero-eyebrow{
    display:inline-flex;
    align-items:center;
    gap:8px;
    background:rgba(255,255,255,.15);
    backdrop-filter:blur(6px);
    padding:6px 16px;
    border-radius:30px;
    font-size:13px;
    font-weight:600;
    margin-bottom:20px;
}

.hero h1{
    font-size:clamp(32px, 5vw, 54px);
    font-weight:800;
    line-height:1.15;
    margin-bottom:16px;
}

.hero p{
    font-size:17px;
    color:rgba(255,255,255,.9);
    margin-bottom:28px;
    max-width:520px;
}

.hero .btn-order{
    background:var(--gold);
    color:var(--primary-dark);
    font-weight:700;
    padding:13px 30px;
    border-radius:12px;
    font-size:15.5px;
    border:none;
    transition:.2s;
}
.hero .btn-order:hover{
    background:#ffb300;
    transform:translateY(-2px);
}

.hero-stats{
    display:flex;
    gap:32px;
    margin-top:40px;
    flex-wrap:wrap;
}
.hero-stats .stat b{
    display:block;
    font-size:26px;
    font-weight:800;
}
.hero-stats .stat span{
    font-size:13px;
    color:rgba(255,255,255,.8);
}

/* ---- Section headers ---- */
.section-heading{
    text-align:center;
    margin-bottom:44px;
}
.section-heading .kicker{
    color:var(--primary);
    font-weight:700;
    font-size:13px;
    text-transform:uppercase;
    letter-spacing:.08em;
    margin-bottom:8px;
    display:block;
}
.section-heading h2{
    font-weight:800;
    font-size:30px;
    margin-bottom:8px;
}
.section-heading p{
    color:var(--muted);
    font-size:14.5px;
}

/* ---- Category cards ---- */
.category-card{
    background:#fff;
    border:1px solid var(--border);
    border-radius:18px;
    text-align:center;
    padding:32px 16px;
    transition:.3s;
    cursor:pointer;
    height:100%;
}
.category-card:hover{
    transform:translateY(-8px);
    box-shadow:0 16px 30px rgba(20,20,43,.08);
    border-color:transparent;
}
.category-card .emoji{
    font-size:44px;
    margin-bottom:12px;
    display:block;
}
.category-card h5{
    font-weight:700;
    font-size:16px;
    margin:0;
}

/* ---- Food cards ---- */
.food-card{
    border:1px solid var(--border);
    border-radius:18px;
    overflow:hidden;
    background:#fff;
    transition:.3s;
    height:100%;
}
.food-card:hover{
    transform:translateY(-6px);
    box-shadow:0 18px 34px rgba(20,20,43,.1);
}
.food-card img{
    height:210px;
    width:100%;
    object-fit:cover;
}
.food-card .card-body{
    padding:18px;
}
.food-card h4{
    font-weight:700;
    font-size:18px;
    margin-bottom:6px;
}
.food-card p{
    color:var(--muted);
    font-size:13.5px;
    margin-bottom:10px;
}
.food-card h5{
    font-weight:800;
    font-size:19px;
    margin-bottom:14px;
}
.food-card .btn-danger{
    border-radius:10px;
    font-weight:600;
    font-size:14px;
    background:var(--primary);
    border:none;
}
.food-card .btn-danger:hover{
    background:var(--primary-dark);
}

/* ---- Why choose ---- */
.why-card{
    background:#fff;
    border:1px solid var(--border);
    border-radius:18px;
    padding:36px 24px;
    text-align:center;
    height:100%;
    transition:.3s;
}
.why-card:hover{
    transform:translateY(-6px);
    box-shadow:0 16px 30px rgba(20,20,43,.08);
}
.why-icon{
    width:64px;
    height:64px;
    border-radius:16px;
    background:var(--primary-light);
    color:var(--primary);
    font-size:28px;
    display:flex;
    align-items:center;
    justify-content:center;
    margin:0 auto 18px;
}
.why-card h4{
    font-weight:700;
    font-size:17px;
    margin-bottom:8px;
}
.why-card p{
    color:var(--muted);
    font-size:14px;
    margin:0;
}

/* ---- Footer ---- */
.footer{
    background:linear-gradient(135deg,#b71c1c,#d32f2f,#e53935);
    color:#fff;
    padding:60px 0 20px;
    margin-top:70px;
}
.footer-logo img{
    border-radius:6px;
    background:#fff;
    padding:6px 10px;
}
.footer-text{
    color:#f8f9fa;
    line-height:26px;
    font-size:14.5px;
    margin-top:16px;
}
.footer h5{
    color:#fff;
    margin-bottom:20px;
    font-weight:bold;
    border-bottom:2px solid var(--gold);
    display:inline-block;
    padding-bottom:5px;
    font-size:16px;
}
.footer-links{ list-style:none; padding:0; }
.footer-links li{ margin-bottom:12px; }
.footer-links a{
    color:#ffffff;
    text-decoration:none;
    transition:.3s;
    font-size:14.5px;
}
.footer-links a:hover{ color:var(--gold); padding-left:6px; }
.footer p{ color:#f8f9fa; margin-bottom:12px; font-size:14.5px; }
.footer p i{ color:var(--gold); margin-right:10px; }
.social-icons{ margin-top:20px; }
.social-icons a{
    width:42px;
    height:42px;
    display:inline-flex;
    justify-content:center;
    align-items:center;
    border-radius:50%;
    background:rgba(255,255,255,.15);
    color:white;
    margin-right:10px;
    font-size:18px;
    transition:.3s;
}
.social-icons a:hover{
    background:var(--gold);
    color:var(--primary-dark);
    transform:translateY(-6px);
}
.footer hr{ border:1px solid rgba(255,255,255,.25); }
.copyright{ text-align:center; color:#fff; font-size:14px; margin-top:20px; }

@media(max-width:768px){
    .footer{ text-align:center; }
    .hero{ text-align:center; min-height:auto; padding:70px 0; }
    .hero-content{ margin:0 auto; }
    .hero-stats{ justify-content:center; }
}
</style>

</head>
<body>

<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-dark shadow">
<div class="container">

<a class="navbar-brand fw-bold" href="home.jsp">
<img src="./images/logo1.png"
     alt="Logo" width="200" height="42">
</a>

<button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
<span class="navbar-toggler-icon"></span>
</button>

<div class="collapse navbar-collapse" id="navbarNav">
<ul class="navbar-nav ms-auto">
    <li class="nav-item">
        <a class="nav-link active" href="home.jsp"><i class="bi bi-house-door-fill"></i> Home</a>
    </li>
    <li class="nav-item">
        <a class="nav-link" href="Food.jsp"><i class="bi bi-grid-fill"></i> Menu</a>
    </li>
    <li class="nav-item">
        <a class="nav-link" href="cart.jsp"><i class="bi bi-cart-fill"></i> Cart</a>
    </li>
</ul>

<ul class="navbar-nav">
<li class="nav-item dropdown">
<a class="nav-link dropdown-toggle fw-bold text-white" href="#" role="button" data-bs-toggle="dropdown">
<i class="bi bi-person-circle"></i> <%=userName%>
</a>
<ul class="dropdown-menu dropdown-menu-end">
<li><h6 class="dropdown-header">Welcome, <%=userName%></h6></li>
<li><a class="dropdown-item" href="Update Profile.jsp"><i class="bi bi-person"></i> My Profile</a></li>
<li><a class="dropdown-item" href="wishlist.jsp"><i class="bi bi-heart"></i> Wishlist</a></li>
<li><hr class="dropdown-divider"></li>
<li><a class="dropdown-item text-danger" href="LogoutServlet"><i class="bi bi-box-arrow-right"></i> Logout</a></li>
</ul>
</li>
</ul>
</div>
</div>
</nav>

<!-- Hero -->
<section class="hero">
<div class="container">
<div class="hero-content">

<span class="hero-eyebrow"><i class="bi bi-lightning-charge-fill"></i> 30-min delivery, guaranteed</span>

<h1>Delicious food, delivered fast to your door.</h1>
<p>Order your favourite meals anytime, anywhere — fresh ingredients, fair prices, and a menu that never gets old.</p>

<a href="Food.jsp" class="btn btn-order">
Order Now <i class="bi bi-arrow-right ms-1"></i>
</a>

<div class="hero-stats">
    <div class="stat"><b>500+</b><span>Dishes on menu</span></div>
    <div class="stat"><b>20k+</b><span>Happy customers</span></div>
    <div class="stat"><b>30 min</b><span>Avg. delivery time</span></div>
</div>

</div>
</div>
</section>

<!-- Categories -->
<div class="container py-5">

<div class="section-heading">
    <span class="kicker">What are you craving?</span>
    <h2>Food Categories</h2>
    <p>Browse by category to find your next favourite meal</p>
</div>

<div class="row g-4">

<div class="col-6 col-md-3">
<div class="category-card">
<span class="emoji">🍕</span>
<h5>Pizza</h5>
</div>
</div>

<div class="col-6 col-md-3">
<div class="category-card">
<span class="emoji">🍔</span>
<h5>Burger</h5>
</div>
</div>

<div class="col-6 col-md-3">
<div class="category-card">
<span class="emoji">🍜</span>
<h5>Noodles</h5>
</div>
</div>

<div class="col-6 col-md-3">
<div class="category-card">
<span class="emoji">🍰</span>
<h5>Desserts</h5>
</div>
</div>

</div>
</div>

<!-- Popular Foods -->
<div class="container py-4">

<div class="section-heading">
    <span class="kicker">Fan favourites</span>
    <h2>Popular Foods</h2>
    <p>The dishes our customers order again and again</p>
</div>

<div class="row g-4">

<%
FoodDAO dao = new FoodDAO();
List<Food> foods = dao.getAllFoods();

int limit = Math.min(foods.size(), 4);

for (int i = 0; i < limit; i++) {

    Food food = foods.get(i);
%>

<div class="col-xl-3 col-lg-3 col-md-6 col-sm-6">

    <div class="card food-card h-100 shadow-sm">

        <img src="<%=request.getContextPath()%>/images/<%=food.getImage()%>"
             class="card-img-top"
             alt="<%=food.getFoodName()%>"
             style="height:220px; object-fit:cover;">

        <div class="card-body">

            <h5 class="card-title">
                <%=food.getFoodName()%>
            </h5>

            <p class="card-text text-muted">
                <%=food.getDescription()%>
            </p>

            <div class="d-flex justify-content-between align-items-center mb-3">

                <h5 class="text-danger mb-0">
                    ₹<%=food.getPrice()%>
                </h5>

                <% if(food.getAvailability().equals("Available")){ %>

                    <span class="badge bg-success">
                        Available
                    </span>

                <% } else { %>

                    <span class="badge bg-danger">
                        Out of Stock
                    </span>

                <% } %>

            </div>

            <div class="d-grid gap-2">


                
                <a href="<%=request.getContextPath()%>/addCart?foodId=<%=food.getFoodId()%>"
   class="btn btn-danger">
    <i class="bi bi-cart-plus-fill"></i>
    Add To Cart
</a>
                

                <a href="productDetails.jsp?id=<%=food.getFoodId()%>"
                   class="btn btn-outline-dark">
                    View Details
                </a>

            </div>

        </div>

    </div>

</div>

<%
}
%>

</div>
</div>

<!-- Why Choose -->
<div class="container py-5">

<div class="section-heading">
    <span class="kicker">Our promise</span>
    <h2>Why Choose Us?</h2>
    <p>We make sure every order arrives fresh, fast and worry-free</p>
</div>

<div class="row g-4">

<div class="col-md-4">
<div class="why-card">
<div class="why-icon"><i class="bi bi-lightning-charge-fill"></i></div>
<h4>Fast Delivery</h4>
<p>Delivered within 30 minutes.</p>
</div>
</div>

<div class="col-md-4">
<div class="why-card">
<div class="why-icon"><i class="bi bi-egg-fried"></i></div>
<h4>Fresh Food</h4>
<p>Prepared with quality ingredients.</p>
</div>
</div>

<div class="col-md-4">
<div class="why-card">
<div class="why-icon"><i class="bi bi-shield-lock-fill"></i></div>
<h4>Secure Payment</h4>
<p>100% safe online payment.</p>
</div>
</div>

</div>
</div>

<!-- Footer -->


<footer class="footer">

<div class="container">

<div class="row">

<!-- Company -->

<div class="col-lg-4 col-md-6 mb-4">

<h3 class="footer-logo">
<img src="./images/logo1.png"
     alt="Logo" width="180" height="40">
</h3>

<p class="footer-text">

Delivering fresh, delicious meals to your doorstep.
Fast delivery, secure payment and quality food at the best prices.

</p>

<div class="social-icons">

<a href="#"><i class="bi bi-facebook"></i></a>

<a href="#"><i class="bi bi-instagram"></i></a>

<a href="#"><i class="bi bi-twitter-x"></i></a>

<a href="#"><i class="bi bi-youtube"></i></a>

</div>

</div>

<!-- Quick Links -->

<div class="col-lg-2 col-md-6 mb-4">

<h5>Quick Links</h5>

<ul class="footer-links">

<li><a href="home.jsp">Home</a></li>

<li><a href="menu.jsp">Menu</a></li>

<li><a href="cart.jsp">Cart</a></li>

<li><a href="./wishlist.jsp">Wishlist</a></li>

</ul>

</div>

<!-- Customer -->

<div class="col-lg-3 col-md-6 mb-4">

<h5>Customer Service</h5>

<ul class="footer-links">

<li><a href="./myOrders.jsp">My Orders</a></li>

</ul>

</div>

<!-- Contact -->

<div class="col-lg-3 col-md-6">

<h5>Contact Us</h5>

<p>

<i class="bi bi-geo-alt-fill"></i>

Ahilyanagar, Maharashtra

</p>

<p>

<i class="bi bi-telephone-fill"></i>

+91 98765432XX

</p>

<p>

<i class="bi bi-envelope-fill"></i>

goodfood@gmail.com

</p>

<p>

<i class="bi bi-clock-fill"></i>

10:00 AM - 11:00 PM

</p>

</div>

</div>

<hr>

<div class="text-center copyright">

© 2026 <b>FoodExpress</b> | All Rights Reserved

</div>

</div>

</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
