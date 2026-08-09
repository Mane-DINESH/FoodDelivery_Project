<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@page import="dao.FoodDAO"%>
<%@page import="model.Food"%>
<%@page import="java.util.List"%>

<%
FoodDAO dao = new FoodDAO();
List<Food> foods = dao.getAllFoods();
%>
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
<title>Food Menu | FoodExpress</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
<link rel="preconnect" href="https://fonts.googleapis.com">
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">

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
.navbar .dropdown-toggle::after{ display:none; }
.navbar-brand img{ border-radius:6px; }

/* ---- Page header ---- */
.page-header{
    text-align:center;
    padding:44px 0 8px;
}
.page-header h2{
    font-weight:800;
    font-size:32px;
    margin-bottom:6px;
}
.page-header p{
    color:var(--muted);
    font-size:14.5px;
}

/* ---- Search bar ---- */
.search-wrap{
    max-width:560px;
    margin:0 auto 40px;
}
.search-wrap .input-group{
    border-radius:14px;
    overflow:hidden;
    box-shadow:0 6px 20px rgba(20,20,43,.06);
}
.search-wrap .input-group-text{
    background:#fff;
    border:1px solid var(--border);
    border-right:none;
    color:var(--muted);
}
#searchFood{
    height:52px;
    font-size:15px;
    border:1px solid var(--border);
    border-left:none;
}
#searchFood:focus{
    box-shadow:none;
    border-color:var(--border);
}

/* ---- Food cards ---- */
.food-card{
    border-radius:18px;
    overflow:hidden;
    background:#fff;
    border:1px solid var(--border);
    transition:.3s;
    height:100%;
}
.food-card:hover{
    transform:translateY(-6px);
    box-shadow:0 18px 34px rgba(20,20,43,.1);
}

.image-container{
    position:relative;
}

.food-image{
    height:190px;
    width:100%;
    object-fit:cover;
    display:block;
    transition:.4s;
}

.food-card:hover .food-image{
    transform:scale(1.06);
}

.category-badge{
    position:absolute;
    left:12px;
    top:12px;
    background:rgba(0,0,0,.55);
    backdrop-filter:blur(4px);
    color:#fff;
    padding:5px 12px;
    border-radius:20px;
    font-size:11.5px;
    font-weight:600;
    letter-spacing:.02em;
}

.wishlist-btn{
    position:absolute;
    right:12px;
    top:12px;
    width:38px;
    height:38px;
    background:#fff;
    border-radius:50%;
    display:flex;
    justify-content:center;
    align-items:center;
    text-decoration:none;
    z-index:10;
    box-shadow:0 4px 12px rgba(0,0,0,.18);
    transition:.25s;
}
.wishlist-btn i{
    color:var(--primary);
    font-size:17px;
}
.wishlist-btn:hover{
    background:var(--primary);
    transform:scale(1.08);
}
.wishlist-btn:hover i{ color:#fff; }

.card-body{
    padding:16px;
}

.food-title{
    font-weight:700;
    font-size:16.5px;
    margin-bottom:6px;
}

.food-desc{
    color:var(--muted);
    font-size:13px;
    height:36px;
    overflow:hidden;
    margin-bottom:12px;
}

.price{
    color:var(--primary);
    font-size:19px;
    font-weight:800;
}

.btn-view-details{
    border-radius:10px;
    font-weight:600;
    font-size:13.5px;
    background:var(--primary);
    border:none;
    color:#fff;
    transition:.2s;
}
.btn-view-details:hover{
    background:var(--primary-dark);
    color:#fff;
}

.badge-available{
    background:#e8f8ee;
    color:#16a34a;
    font-weight:600;
    padding:5px 10px;
    border-radius:20px;
    font-size:11.5px;
}
.badge-outstock{
    background:#f1f2f6;
    color:#8a90a2;
    font-weight:600;
    padding:5px 10px;
    border-radius:20px;
    font-size:11.5px;
}

.no-results{
    text-align:center;
    padding:60px 20px;
    color:var(--muted);
    display:none;
}
.no-results i{
    font-size:40px;
    color:#d7dbe6;
    display:block;
    margin-bottom:10px;
}

/* ---- Footer ---- */
.footer{
    background:linear-gradient(135deg,#b71c1c,#d32f2f,#e53935);
    color:#fff;
    padding:60px 0 20px;
    margin-top:70px;
}
.footer-logo{
    font-size:30px;
    font-weight:bold;
    color:#fff;
    margin-bottom:15px;
    text-shadow:2px 2px 8px rgba(0,0,0,.3);
}
.footer-text{
    color:#f8f9fa;
    line-height:26px;
    font-size:14.5px;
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
    .page-header h2{ font-size:26px; }
}
</style>

</head>

<body>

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
        <a class="nav-link" href="home.jsp"><i class="bi bi-house-door-fill"></i> Home</a>
    </li>
    <li class="nav-item">
        <a class="nav-link active" href="Food.jsp"><i class="bi bi-grid-fill"></i> Menu</a>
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
<li><a class="dropdown-item text-danger" href="./index.jsp"><i class="bi bi-box-arrow-right"></i> Logout</a></li>
</ul>
</li>
</ul>
</div>
</div>
</nav>

<div class="container">

<div class="page-header">
    <h2>Explore Our Menu</h2>
    <p>Handpicked favourites, made fresh every day.</p>
</div>

<div class="search-wrap">
    <div class="input-group">
        <span class="input-group-text"><i class="bi bi-search"></i></span>
        <input type="text" id="searchFood" class="form-control" placeholder="Search by name or category...">
    </div>
</div>

<div class="row" id="foodGrid">

<%
for(Food food : foods){
%>

<div class="col-lg-3 col-md-4 col-sm-6 mb-4 food-item">

    <div class="card food-card border-0">

        <div class="image-container">

            <a href="addWishlist?foodId=<%=food.getFoodId()%>" class="wishlist-btn">
                <i class="bi bi-heart-fill"></i>
            </a>

            <img src="<%=request.getContextPath()%>/images/<%=food.getImage()%>" class="food-image">

            <span class="category-badge"><%=food.getCategoryName()%></span>

        </div>

        <div class="card-body">

            <h6 class="food-title"><%=food.getFoodName()%></h6>

            <p class="food-desc"><%=food.getDescription()%></p>

            <div class="d-flex justify-content-between align-items-center mb-2">

                <span class="price">&#8377; <%=food.getPrice()%></span>

                <% if(food.getAvailability().equals("Available")){ %>
                    <span class="badge-available">Available</span>
                <% }else{ %>
                    <span class="badge-outstock">Out of Stock</span>
                <% } %>

            </div>

            <a href="productDetails.jsp?id=<%=food.getFoodId()%>" class="btn btn-view-details w-100">
                View Details
            </a>

        </div>

    </div>

</div>

<%
}
%>

</div>

<div class="no-results" id="noResults">
    <i class="bi bi-search"></i>
    No dishes match your search.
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

<script>
document.getElementById("searchFood").addEventListener("keyup", function () {
    let search = this.value.toLowerCase();
    let cards = document.querySelectorAll(".food-item");
    let visibleCount = 0;

    cards.forEach(function(card){
        let foodName = card.querySelector(".food-title").innerText.toLowerCase();
        let category = card.querySelector(".category-badge").innerText.toLowerCase();

        if(foodName.indexOf(search) > -1 || category.indexOf(search) > -1){
            card.style.display = "";
            visibleCount++;
        }else{
            card.style.display = "none";
        }
    });

    document.getElementById("noResults").style.display = visibleCount === 0 ? "block" : "none";
});
</script>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
