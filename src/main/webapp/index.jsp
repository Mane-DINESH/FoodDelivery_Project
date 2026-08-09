<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
// ---- Login validation ----
// Home page stays public/visible to everyone, but we check the session
// so the navbar and every "action" button (Add to Cart, Order Now, etc.)
// can behave differently for logged-in users vs guests.

String userName = (String) session.getAttribute("userName");
Integer userId   = (Integer) session.getAttribute("userId");

boolean isLoggedIn = (userName != null && userId != null);
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>FoodExpress | Home</title>

<!-- Bootstrap CSS -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<!-- Bootstrap Icons -->
<link rel="stylesheet"
href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

<link rel="preconnect" href="https://fonts.googleapis.com">
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700;800&display=swap" rel="stylesheet">

<style>

:root{
    --primary:#dc3545;
    --primary-dark:#b71c1c;
    --primary-light:#e53935;
    --gold:#ffc107;
    --ink:#212529;
    --muted:#6c757d;
    --bg:#f8f9fa;
    --radius:18px;
    --shadow-sm:0 2px 10px rgba(17,17,26,.06);
    --shadow-md:0 10px 30px rgba(17,17,26,.08);
}

*{
    font-family:'Poppins',sans-serif;
}

body{
    background:var(--bg);
}

a{
    text-decoration:none;
}

/* ---------------- Navbar ---------------- */

.navbar{
    background:linear-gradient(135deg,var(--primary-dark),var(--primary),var(--primary-light)) !important;
    box-shadow:0 4px 20px rgba(183,28,28,.25);
    padding:14px 0;
}

.navbar-brand img{
    filter:drop-shadow(0 2px 4px rgba(0,0,0,.15));
}

.navbar .nav-link{
    font-weight:500;
    padding:8px 16px !important;
    border-radius:50px;
    transition:.25s;
}

.navbar .nav-link:hover,
.navbar .nav-link.active{
    background:rgba(255,255,255,.18);
    color:#fff !important;
}

.navbar .dropdown-toggle{
    background:rgba(255,255,255,.12);
    border-radius:50px;
    padding:8px 16px !important;
}

.dropdown-menu{
    border:none;
    border-radius:14px;
    box-shadow:var(--shadow-md);
    padding:8px;
    margin-top:12px !important;
}

.dropdown-item{
    border-radius:10px;
    padding:9px 14px;
    font-weight:500;
    transition:.2s;
}

.dropdown-item:hover{
    background:#fdecea;
    color:var(--primary);
}

.btn-login-nav{
    background:#fff;
    color:var(--primary) !important;
    font-weight:600;
    border-radius:50px;
    padding:8px 20px !important;
    transition:.25s;
}

.btn-login-nav:hover{
    background:var(--gold);
    color:var(--primary-dark) !important;
}

/* ---------------- Hero ---------------- */

.hero{
    min-height:85vh;
    background:linear-gradient(rgba(0,0,0,.6),rgba(0,0,0,.6)),
    url("https://images.unsplash.com/photo-1504674900247-0877df9cc836");
    background-size:cover;
    background-position:center;
    display:flex;
    align-items:center;
    justify-content:center;
    color:white;
    text-align:center;
    padding:60px 20px;
}

.hero h1{
    font-size:60px;
    font-weight:800;
    margin-bottom:14px;
}

.hero p{
    font-size:20px;
    color:rgba(255,255,255,.9);
    margin-bottom:26px;
}

.hero .btn{
    border-radius:50px;
    padding:14px 36px;
    font-weight:700;
    font-size:17px;
    box-shadow:0 10px 26px rgba(0,0,0,.3);
    transition:.25s;
    border:none;
}

.hero .btn:hover{
    transform:translateY(-3px);
}

.welcome-pill{
    display:inline-flex;
    align-items:center;
    gap:8px;
    background:rgba(255,255,255,.15);
    border:1px solid rgba(255,255,255,.3);
    padding:8px 18px;
    border-radius:50px;
    font-size:14px;
    font-weight:500;
    margin-bottom:20px;
}

/* ---------------- Section Headings ---------------- */

.section-title{
    font-weight:800;
    font-size:2rem;
    text-align:center;
    margin-bottom:40px;
    position:relative;
}

.section-title span{
    display:block;
    font-size:13px;
    font-weight:700;
    letter-spacing:1px;
    text-transform:uppercase;
    color:var(--primary);
    margin-bottom:6px;
}

/* ---------------- Category Cards ---------------- */

.category-card{

    transition:.3s;
    cursor:pointer;
    border:none;
    border-radius:var(--radius);
    box-shadow:var(--shadow-sm);
    background:#fff;

}

.category-card:hover{

    transform:translateY(-8px);
    box-shadow:var(--shadow-md);

}

.category-card h1{
    font-size:44px;
    margin-bottom:6px;
}

.category-card h5{
    font-weight:600;
    margin:0;
}

/* ---------------- Food Cards ---------------- */

.food-card{

    transition:.3s;
    border:none;
    border-radius:var(--radius);
    overflow:hidden;
    box-shadow:var(--shadow-sm);
    height:100%;

}

.food-card:hover{

    transform:translateY(-6px);
    box-shadow:var(--shadow-md);

}

.food-card img{

    height:220px;
    object-fit:cover;

}

.food-card .card-body{
    padding:22px;
}

.food-card h4{
    font-weight:700;
    font-size:1.15rem;
    margin-bottom:6px;
}

.food-card p{
    color:var(--muted);
    font-size:14px;
    margin-bottom:10px;
}

.food-card h5{
    font-weight:800;
    font-size:1.3rem;
}

.food-card .btn{
    border-radius:10px;
    font-weight:600;
    padding:11px;
    transition:.2s;
}

.food-card .btn:hover{
    transform:translateY(-2px);
}

/* ---------------- Offer ---------------- */

.offer{

    background:linear-gradient(135deg,var(--primary-dark),var(--primary));
    color:white;
    border-radius:var(--radius);
    padding:50px;
    text-align:center;
    box-shadow:var(--shadow-md);
    position:relative;
    overflow:hidden;

}

.offer::after{
    content:"";
    position:absolute;
    inset:0;
    background:radial-gradient(circle at 15% 20%,rgba(255,255,255,.12),transparent 40%),
               radial-gradient(circle at 85% 80%,rgba(255,255,255,.1),transparent 45%);
}

.offer h2{
    position:relative;
    font-weight:800;
    margin-bottom:10px;
}

.offer p{
    position:relative;
    font-size:16px;
    margin-bottom:22px;
}

.offer strong{
    background:rgba(255,255,255,.2);
    padding:4px 12px;
    border-radius:8px;
    letter-spacing:1px;
}

.offer .btn{
    position:relative;
    border-radius:50px;
    padding:13px 32px;
    font-weight:700;
    border:none;
    transition:.25s;
}

.offer .btn:hover{
    transform:translateY(-3px);
}

/* ---------------- Why Choose Us ---------------- */

.why-card{
    padding:20px;
}

.why-card h1{
    font-size:48px;
    margin-bottom:10px;
}

.why-card h4{
    font-weight:700;
    margin-bottom:8px;
}

.why-card p{
    color:var(--muted);
    font-size:14.5px;
}

/* Footer */

.footer{

    background:linear-gradient(135deg,#b71c1c,#d32f2f,#e53935);
    color:#fff;
    padding:60px 0 20px;
    margin-top:70px;
    animation:fadeUp .8s ease;

}

.footer-logo{

    font-size:32px;
    font-weight:bold;
    color:#fff;
    margin-bottom:15px;
    text-shadow:2px 2px 8px rgba(0,0,0,.3);

}

.footer-text{

    color:#f8f9fa;
    line-height:28px;

}

.footer h5{

    color:#fff;
    margin-bottom:20px;
    font-weight:bold;
    border-bottom:2px solid #ffc107;
    display:inline-block;
    padding-bottom:5px;

}

.footer-links{

    list-style:none;
    padding:0;

}

.footer-links li{

    margin-bottom:12px;

}

.footer-links a{

    color:#ffffff;
    text-decoration:none;
    transition:.3s;

}

.footer-links a:hover{

    color:#ffc107;
    padding-left:10px;

}

.footer p{

    color:#f8f9fa;
    margin-bottom:12px;

}

.footer p i{

    color:#ffc107;
    margin-right:10px;

}

/* Social Icons */

.social-icons{

    margin-top:20px;

}

.social-icons a{

    width:45px;
    height:45px;
    display:inline-flex;
    justify-content:center;
    align-items:center;
    border-radius:50%;
    background:rgba(255,255,255,.2);
    color:white;
    margin-right:10px;
    font-size:20px;
    transition:.4s;

}

.social-icons a:hover{

    background:#ffc107;
    color:#dc3545;
    transform:translateY(-8px) rotate(360deg);

}

.footer hr{

    border:1px solid rgba(255,255,255,.3);

}

.copyright{

    text-align:center;
    color:#fff;
    font-size:15px;
    margin-top:20px;

}

/* Animation */

@keyframes fadeUp{

    from{

        opacity:0;
        transform:translateY(60px);

    }

    to{

        opacity:1;
        transform:translateY(0);

    }

}

/* ================= RESPONSIVE ================= */

@media(max-width:991px){

    .hero h1{
        font-size:44px;
    }

    .hero p{
        font-size:18px;
    }

    .offer{
        padding:36px 24px;
    }
}

@media(max-width:768px){

    .footer{

        text-align:center;

    }

    .social-icons{

        margin-bottom:20px;

    }

    .hero{
        min-height:auto;
        padding:80px 16px;
        text-align:center;
    }

    .hero h1{
        font-size:32px;
    }

    .hero p{
        font-size:16px;
    }

    .section-title{
        font-size:1.6rem;
    }

    .why-card{
        margin-bottom:20px;
    }
}

@media(max-width:480px){

    .hero h1{
        font-size:26px;
    }

    .hero .btn{
        padding:12px 26px;
        font-size:15px;
    }

    .offer h2{
        font-size:1.5rem;
    }
}

</style>

</head>

<body>

<!-- Navbar -->

<nav class="navbar navbar-expand-lg navbar-dark shadow">

<div class="container">

<a class="navbar-brand fw-bold" href="home.jsp">
<img src="./images/logo1.png"
     alt="Logo" width="180" height="40">
</a>

<button class="navbar-toggler"
type="button"
data-bs-toggle="collapse"
data-bs-target="#navbarNav">

<span class="navbar-toggler-icon"></span>

</button>

<div class="collapse navbar-collapse" id="navbarNav">

<ul class="navbar-nav ms-auto">

    <li class="nav-item">
        <a class="nav-link active" href="home.jsp">
            <i class="bi bi-house-door-fill"></i>
            Home
        </a>
    </li>

    <li class="nav-item">
        <a class="nav-link" href="Food.jsp">
            <i class="bi bi-grid-fill"></i>
            Menu
        </a>
    </li>

    <li class="nav-item">
        <a class="nav-link" href="cart.jsp">
            <i class="bi bi-cart-fill"></i>
            Cart
        </a>
    </li>

</ul>

<ul class="navbar-nav">

<%
// ---- Navbar login state ----
if(isLoggedIn){
%>

<li class="nav-item dropdown">

<a class="nav-link dropdown-toggle fw-bold text-white"
href="#"
role="button"
data-bs-toggle="dropdown">

<i class="bi bi-person-circle"></i>

<%=userName%>

</a>

<ul class="dropdown-menu dropdown-menu-end">

<li>
<h6 class="dropdown-header">
Welcome, <%=userName%>
</h6>
</li>

<li>
<a class="dropdown-item" href="Update Profile.jsp">
<i class="bi bi-person"></i>
My Profile
</a>
</li>

<li>
<a class="dropdown-item" href="wishlist.jsp">
<i class="bi bi-heart"></i>
Wishlist
</a>
</li>

<li>
<a class="dropdown-item" href="myOrders.jsp">
<i class="bi bi-bag-check"></i>
My Orders
</a>
</li>

<li><hr class="dropdown-divider"></li>

<li>
<a class="dropdown-item text-danger" href="LogoutServlet">
<i class="bi bi-box-arrow-right"></i>
Logout
</a>
</li>

</ul>

</li>

<%
}else{
%>

<li class="nav-item">
    <a class="nav-link btn-login-nav" href="login.jsp">
        <i class="bi bi-person-circle"></i> Login
    </a>
</li>

<%
}
%>

</ul>

</div>

</div>

</nav>

<!-- Hero -->

<section class="hero">

<div>

<%
if(isLoggedIn){
%>

<div class="welcome-pill">
    <i class="bi bi-emoji-smile-fill"></i>
    Welcome back, <%=userName%>!
</div>

<%
}
%>

<h1>Delicious Food Delivered Fast</h1>

<p>Fresh • Fast • Affordable</p>

<%
// ---- Order Now validation ----
// Logged in users go straight to the menu, guests are sent to login first.
String orderNowLink = isLoggedIn ? "Food.jsp" : "login.jsp";
%>

<a href="<%=orderNowLink%>" class="btn btn-warning btn-lg">
<%if(!isLoggedIn){%>
<i class="bi bi-box-arrow-in-right"></i>
<%} %>
Order Now
</a>

</div>

</section>

<!-- Categories -->

<div class="container py-5">

<h2 class="section-title">
<span>Explore</span>
Food Categories
</h2>

<div class="row g-4">

<div class="col-6 col-md-3">

<a href="<%=isLoggedIn ? "Food.jsp?category=Pizza" : "login.jsp"%>" class="text-decoration-none text-dark">
<div class="card category-card p-4 text-center">

<h1>🍕</h1>

<h5>Pizza</h5>

</div>
</a>

</div>

<div class="col-6 col-md-3">

<a href="<%=isLoggedIn ? "Food.jsp?category=Burger" : "login.jsp"%>" class="text-decoration-none text-dark">
<div class="card category-card p-4 text-center">

<h1>🍔</h1>

<h5>Burger</h5>

</div>
</a>

</div>

<div class="col-6 col-md-3">

<a href="<%=isLoggedIn ? "Food.jsp?category=Chicken" : "login.jsp"%>" class="text-decoration-none text-dark">
<div class="card category-card p-4 text-center">

<h1>🍗</h1>

<h5>Chicken</h5>

</div>
</a>

</div>

<div class="col-6 col-md-3">

<a href="<%=isLoggedIn ? "Food.jsp?category=Desserts" : "login.jsp"%>" class="text-decoration-none text-dark">
<div class="card category-card p-4 text-center">

<h1>🍰</h1>

<h5>Desserts</h5>

</div>
</a>

</div>

</div>

</div>

<!-- Popular Foods -->

<div class="container pb-5">

<h2 class="section-title">
<span>Most Loved</span>
Popular Foods
</h2>

<div class="row g-4">

<div class="col-md-4">

<div class="card food-card">

<img src="https://images.unsplash.com/photo-1513104890138-7c749659a591" class="card-img-top">

<div class="card-body">

<h4>Cheese Pizza</h4>

<p>Crispy crust with extra cheese.</p>

<h5 class="text-danger">₹299</h5>

<a href="<%=isLoggedIn ? "Food.jsp" : "login.jsp"%>" class="btn btn-danger w-100">
<%if(isLoggedIn){%>
<i class="bi bi-cart-plus-fill"></i>
<%}else{%>
<i class="bi bi-box-arrow-in-right"></i>
<%} %>
<%=isLoggedIn ? "Add To Cart" : "Login To Order"%>
</a>

</div>

</div>

</div>

<div class="col-md-4">

<div class="card food-card">

<img src="https://images.unsplash.com/photo-1568901346375-23c9450c58cd" class="card-img-top">

<div class="card-body">

<h4>Chicken Burger</h4>

<p>Juicy burger with crispy fries.</p>

<h5 class="text-danger">₹199</h5>

<a href="<%=isLoggedIn ? "Food.jsp" : "login.jsp"%>" class="btn btn-danger w-100">
<%if(isLoggedIn){%>
<i class="bi bi-cart-plus-fill"></i>
<%}else{%>
<i class="bi bi-box-arrow-in-right"></i>
<%} %>
<%=isLoggedIn ? "Add To Cart" : "Login To Order"%>
</a>

</div>

</div>

</div>

<div class="col-md-4">

<div class="card food-card">

<img src="https://images.unsplash.com/photo-1585032226651-759b368d7246" class="card-img-top">

<div class="card-body">

<h4>Veg Noodles</h4>

<p>Healthy noodles with vegetables.</p>

<h5 class="text-danger">₹149</h5>

<a href="<%=isLoggedIn ? "Food.jsp" : "login.jsp"%>" class="btn btn-danger w-100">
<%if(isLoggedIn){%>
<i class="bi bi-cart-plus-fill"></i>
<%}else{%>
<i class="bi bi-box-arrow-in-right"></i>
<%} %>
<%=isLoggedIn ? "Add To Cart" : "Login To Order"%>
</a>

</div>

</div>

</div>

</div>

</div>

<!-- Offer -->

<div class="container mb-5">

<div class="offer">

<h2>
🔥 Flat 50% OFF
</h2>

<p>

Use Coupon Code

<strong>FOOD50</strong>

</p>

<a href="<%=isLoggedIn ? "Food.jsp" : "login.jsp"%>" class="btn btn-warning btn-lg">

<%if(!isLoggedIn){%>
<i class="bi bi-box-arrow-in-right"></i>
<%} %>
Order Now

</a>

</div>

</div>

<!-- Why Choose Us -->

<div class="container py-5">

<h2 class="section-title">
<span>Our Promise</span>
Why Choose FoodExpress?
</h2>

<div class="row text-center">

<div class="col-md-4 why-card">

<h1>🚀</h1>

<h4>Fast Delivery</h4>

<p>Delivered within 30 minutes.</p>

</div>

<div class="col-md-4 why-card">

<h1>🍽</h1>

<h4>Fresh Food</h4>

<p>Prepared by experienced chefs.</p>

</div>

<div class="col-md-4 why-card">

<h1>💳</h1>

<h4>Secure Payment</h4>

<p>100% Safe Payment Gateway.</p>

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
