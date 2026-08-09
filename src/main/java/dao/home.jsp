<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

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
<title>Food Delivery</title>

<!-- Bootstrap CSS -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<!-- Bootstrap Icons -->
<link rel="stylesheet"
href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

<style>

body{
    background:#f8f9fa;
}

/* Hero Section */

.hero{
    background:linear-gradient(rgba(0,0,0,.6),rgba(0,0,0,.6)),
    url("https://images.unsplash.com/photo-1504674900247-0877df9cc836");
    background-size:cover;
    background-position:center;
    height:85vh;
    color:white;
    display:flex;
    justify-content:center;
    align-items:center;
    text-align:center;
}

.hero h1{
    font-size:55px;
    font-weight:bold;
}

.hero p{
    font-size:20px;
}

.category-card{
    transition:.3s;
    cursor:pointer;
}

.category-card:hover{
    transform:translateY(-8px);
}

.food-card img{
    height:220px;
    object-fit:cover;
}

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

/* Responsive */

@media(max-width:768px){

    .footer{

        text-align:center;

    }

    .social-icons{

        margin-bottom:20px;

    }

}


</style>

</head>
<body>

<!-- Navbar -->

<nav class="navbar navbar-expand-lg navbar-dark bg-danger shadow">

<div class="container">

<a class="navbar-brand fw-bold" href="home.jsp">
🍔 FoodExpress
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


    <li class="nav-item">
        <a class="nav-link" href="contact.jsp">
      <i class="bi bi-geo-alt-fill"></i> Location
     
        </a>
    </li>

   

</ul>

<ul class="navbar-nav">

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

<li><hr class="dropdown-divider"></li>

<li>
<a class="dropdown-item text-danger" href="./index.jsp">
<i class="bi bi-box-arrow-right"></i>
Logout
</a>
</li>

</ul>

</li>

</ul>

</div>

</div>

</nav>

<!-- Hero -->

<section class="hero">

<div>

<h1>Delicious Food Delivered Fast</h1>

<p>Order your favourite meals anytime, anywhere.</p>

<a href="#" class="btn btn-warning btn-lg">
Order Now
</a>

</div>

</section>

<!-- Categories -->

<div class="container py-5">

<h2 class="text-center mb-4">
Food Categories
</h2>

<div class="row g-4">

<div class="col-md-3">

<div class="card category-card text-center p-4">

<h1>🍕</h1>

<h5>Pizza</h5>

</div>

</div>

<div class="col-md-3">

<div class="card category-card text-center p-4">

<h1>🍔</h1>

<h5>Burger</h5>

</div>

</div>

<div class="col-md-3">

<div class="card category-card text-center p-4">

<h1>🍜</h1>

<h5>Noodles</h5>

</div>

</div>

<div class="col-md-3">

<div class="card category-card text-center p-4">

<h1>🍰</h1>

<h5>Desserts</h5>

</div>

</div>

</div>

</div>

<!-- Popular Foods -->

<div class="container">

<h2 class="text-center mb-4">
Popular Foods
</h2>

<div class="row g-4">

<div class="col-md-4">

<div class="card food-card">

<img src="https://images.unsplash.com/photo-1513104890138-7c749659a591"
class="card-img-top">

<div class="card-body">

<h4>Cheese Pizza</h4>

<p>Fresh cheese with crispy crust.</p>

<h5 class="text-danger">₹299</h5>

<button class="btn btn-danger w-100">
Add to Cart
</button>

</div>

</div>

</div>

<div class="col-md-4">

<div class="card food-card">

<img src="https://images.unsplash.com/photo-1568901346375-23c9450c58cd"
class="card-img-top">

<div class="card-body">

<h4>Chicken Burger</h4>

<p>Juicy chicken burger with fries.</p>

<h5 class="text-danger">₹199</h5>

<button class="btn btn-danger w-100">
Add to Cart
</button>

</div>

</div>

</div>

<div class="col-md-4">

<div class="card food-card">

<img src="https://images.unsplash.com/photo-1585032226651-759b368d7246"
class="card-img-top">

<div class="card-body">

<h4>Veg Noodles</h4>

<p>Healthy noodles with vegetables.</p>

<h5 class="text-danger">₹149</h5>

<button class="btn btn-danger w-100">
Add to Cart
</button>

</div>

</div>

</div>

</div>

</div>

<!-- Why Choose -->

<div class="container py-5">

<h2 class="text-center mb-5">
Why Choose Us?
</h2>

<div class="row text-center">

<div class="col-md-4">

<h1>🚀</h1>

<h4>Fast Delivery</h4>

<p>Delivered within 30 minutes.</p>

</div>

<div class="col-md-4">

<h1>🍽</h1>

<h4>Fresh Food</h4>

<p>Prepared with quality ingredients.</p>

</div>

<div class="col-md-4">

<h1>💳</h1>

<h4>Secure Payment</h4>

<p>100% safe online payment.</p>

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
🍔 FoodExpress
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

<li><a href="wishlist.jsp">Wishlist</a></li>

<li><a href="contact.jsp">Contact</a></li>

</ul>

</div>

<!-- Customer -->

<div class="col-lg-3 col-md-6 mb-4">

<h5>Customer Service</h5>

<ul class="footer-links">

<li><a href="#">My Orders</a></li>

<li><a href="#">Track Order</a></li>

<li><a href="#">Privacy Policy</a></li>

<li><a href="#">Terms & Conditions</a></li>

<li><a href="#">Refund Policy</a></li>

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

+91 9876543210

</p>

<p>

<i class="bi bi-envelope-fill"></i>

foodexpress@gmail.com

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