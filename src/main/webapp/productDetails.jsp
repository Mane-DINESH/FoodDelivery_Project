<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%@page import="dao.FoodDAO"%>
<%@page import="model.Food"%>
<%@page import="java.util.List"%>

<%
int id=Integer.parseInt(request.getParameter("id"));

FoodDAO dao=new FoodDAO();

Food food=dao.getFoodById(id);

List<Food> relatedFoods=dao.getRelatedFoods(food.getCategoryId(),id);
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Product Details | FoodExpress</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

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
    --bg:#f6f7fb;
    --radius:18px;
    --shadow-sm:0 2px 10px rgba(17,17,26,.06);
    --shadow-md:0 10px 30px rgba(17,17,26,.08);
}

*{
    font-family:'Poppins',sans-serif;
}

body{
    background:var(--bg);
    color:var(--ink);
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

/* ---------------- Breadcrumb ---------------- */

.breadcrumb-bar{
    padding:18px 0;
}

.breadcrumb-bar a{
    color:var(--muted);
    font-weight:500;
    font-size:14px;
}

.breadcrumb-bar a:hover{
    color:var(--primary);
}

.breadcrumb-bar .current{
    color:var(--ink);
    font-weight:600;
    font-size:14px;
}

.breadcrumb-bar i{
    font-size:11px;
    color:#c9ccd1;
    margin:0 6px;
}

/* ---------------- Product Section ---------------- */

.product-panel{
    background:#fff;
    border-radius:var(--radius);
    box-shadow:var(--shadow-md);
    padding:32px;
}

.product-image-wrap{
    position:relative;
    border-radius:16px;
    overflow:hidden;
    box-shadow:var(--shadow-sm);
}

.product-image{
    width:100%;
    height:440px;
    object-fit:cover;
    display:block;
    transition:.4s ease;
}

.product-image-wrap:hover .product-image{
    transform:scale(1.04);
}

.category-pill{
    display:inline-block;
    background:#fff0f1;
    color:var(--primary);
    font-size:12.5px;
    font-weight:600;
    padding:6px 14px;
    border-radius:50px;
    margin-bottom:12px;
    letter-spacing:.3px;
    text-transform:uppercase;
}

.product-title{
    font-weight:800;
    font-size:2rem;
    margin-bottom:10px;
    line-height:1.25;
}

.rating{
    color:var(--gold);
    font-size:18px;
    letter-spacing:2px;
    margin-bottom:14px;
}

.rating span{
    color:var(--muted);
    font-size:13.5px;
    letter-spacing:0;
    margin-left:6px;
    font-weight:500;
}

.price{
    font-size:34px;
    color:var(--primary-dark);
    font-weight:800;
    margin-bottom:0;
}

.price small{
    font-size:14px;
    color:var(--muted);
    font-weight:500;
    margin-left:8px;
}

.product-desc{
    color:var(--muted);
    font-size:15px;
    line-height:1.8;
    margin:18px 0;
}

.meta-row{
    display:flex;
    align-items:center;
    gap:10px;
    padding:12px 0;
    border-bottom:1px solid #f1f1f4;
    font-size:14.5px;
}

.meta-row b{
    color:var(--ink);
    min-width:110px;
    font-weight:600;
}

.badge{
    font-weight:600;
    padding:6px 12px;
    border-radius:50px;
    font-size:12.5px;
}

/* Quantity Stepper */

.qty-label{
    font-weight:600;
    font-size:13.5px;
    text-transform:uppercase;
    letter-spacing:.4px;
    color:var(--muted);
    margin-bottom:8px;
    display:block;
}

.qty-stepper{
    display:inline-flex;
    align-items:center;
    border:1.5px solid #eee;
    border-radius:12px;
    overflow:hidden;
    width:150px;
}

.qty-stepper button{
    background:#fff5f5;
    border:none;
    color:var(--primary);
    font-weight:700;
    font-size:18px;
    width:44px;
    height:44px;
    cursor:pointer;
    transition:.2s;
}

.qty-stepper button:hover{
    background:var(--primary);
    color:#fff;
}

.qty-stepper input{
    border:none;
    text-align:center;
    width:62px;
    height:44px;
    font-weight:700;
    font-size:15px;
    -moz-appearance:textfield;
}

.qty-stepper input::-webkit-outer-spin-button,
.qty-stepper input::-webkit-inner-spin-button{
    -webkit-appearance:none;
    margin:0;
}

/* Action Buttons */

.action-buttons{
    margin-top:26px;
}

.btn{
    border-radius:12px;
    font-weight:600;
    font-size:15px;
    padding:13px 20px;
    transition:.25s;
}

.btn-danger{
    background:var(--primary);
    border-color:var(--primary);
    box-shadow:0 8px 20px rgba(220,53,69,.25);
}

.btn-danger:hover{
    background:var(--primary-dark);
    border-color:var(--primary-dark);
    transform:translateY(-2px);
}

.btn-outline-danger{
    border:1.5px solid var(--primary);
    color:var(--primary);
}

.btn-outline-danger:hover{
    background:var(--primary);
    color:#fff;
    transform:translateY(-2px);
}

/* ---------------- Delivery Card ---------------- */

.delivery-card{
    border:none;
    border-radius:16px;
    box-shadow:var(--shadow-sm);
    overflow:hidden;
    margin-top:32px;
}

.delivery-card .card-header{
    background:linear-gradient(135deg,#1b8a4c,#28a745);
    font-weight:700;
    font-size:15px;
    border:none;
    padding:14px 20px;
}

.delivery-card .card-body{
    display:flex;
    flex-wrap:wrap;
    gap:24px;
    padding:20px;
    background:#fff;
}

.delivery-item{
    display:flex;
    align-items:center;
    gap:10px;
    font-size:14.5px;
    color:var(--ink);
    font-weight:500;
}

.delivery-item i{
    font-size:20px;
    color:#28a745;
}

/* ---------------- Related Products ---------------- */

.section-heading{
    font-weight:800;
    font-size:1.6rem;
    margin:50px 0 24px;
    position:relative;
    padding-left:16px;
}

.section-heading::before{
    content:"";
    position:absolute;
    left:0;
    top:4px;
    bottom:4px;
    width:5px;
    background:var(--primary);
    border-radius:4px;
}

.related .card{
    border:none;
    border-radius:16px;
    box-shadow:var(--shadow-sm);
    overflow:hidden;
    transition:.3s;
    height:100%;
}

.related .card:hover{
    transform:translateY(-6px);
    box-shadow:var(--shadow-md);
}

.related img{
    height:180px;
    object-fit:cover;
    width:100%;
}

.related .card-body{
    text-align:center;
    padding:18px;
}

.related .card-body h5{
    font-weight:600;
    font-size:16px;
    margin-bottom:6px;
}

.related .card-body p{
    color:var(--primary-dark);
    font-weight:700;
    font-size:15px;
    margin-bottom:14px;
}

.related .btn{
    padding:9px 22px;
    font-size:14px;
}

.no-related{
    color:var(--muted);
    font-size:14.5px;
    padding:20px 0;
}

/* ---------------- Footer ---------------- */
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

/* ================= RESPONSIVE ================= */

@media(max-width:991px){

    .product-panel{
        padding:24px;
    }

    .product-image{
        height:340px;
        margin-bottom:24px;
    }

    .product-title{
        font-size:1.7rem;
    }

    .price{
        font-size:28px;
    }
}

@media(max-width:768px){

    .footer{ text-align:center; }

    .product-panel{
        padding:18px;
        border-radius:14px;
    }

    .product-image{
        height:260px;
    }

    .section-heading{
        font-size:1.35rem;
        margin:38px 0 18px;
    }

    .delivery-card .card-body{
        flex-direction:column;
        gap:14px;
    }

    .action-buttons .btn{
        width:100%;
    }
}

@media(max-width:480px){

    .product-title{
        font-size:1.4rem;
    }

    .price{
        font-size:24px;
    }

    .meta-row{
        flex-wrap:wrap;
    }
}

</style>

</head>

<body>

<nav class="navbar navbar-expand-lg navbar-dark">

<div class="container">

<a class="navbar-brand fw-bold" href="home.jsp">

<img src="./images/logo1.png"
     alt="Logo" width="180" height="40">

</a>

</div>

</nav>

<div class="container">

<!-- Breadcrumb -->

<div class="breadcrumb-bar">
    <a href="home.jsp">Home</a>
    <i class="bi bi-chevron-right"></i>
    <a href="Food.jsp">Menu</a>
    <i class="bi bi-chevron-right"></i>
    <span class="current"><%=food.getFoodName()%></span>
</div>

<div class="product-panel">

<div class="row g-4">

<!-- Product Image -->

<div class="col-md-6">

<div class="product-image-wrap">
<img
src="<%=request.getContextPath()%>/images/<%=food.getImage()%>"
class="product-image">
</div>

</div>

<!-- Product Details -->

<div class="col-md-6">

<span class="category-pill"><%=food.getCategoryName()%></span>

<h2 class="product-title">

<%=food.getFoodName()%>

</h2>

<div class="rating">

★★★★★ <span>(4.8 / 5.0)</span>

</div>

<h3 class="price">

₹<%=food.getPrice()%> <small>per item</small>

</h3>

<p class="product-desc">

<%=food.getDescription()%>

</p>

<div class="meta-row">

<b>Availability</b>

<%
if(food.getAvailability().equalsIgnoreCase("Available")){
%>

<span class="badge bg-success">

<i class="bi bi-check-circle-fill"></i> Available

</span>

<%
}else{
%>

<span class="badge bg-danger">

<i class="bi bi-x-circle-fill"></i> Out Of Stock

</span>

<%
}
%>

</div>

<div class="mt-4">

<label class="qty-label">Quantity</label>

<div class="qty-stepper">
    <button type="button" onclick="stepQty(-1)">−</button>
    <input type="number" id="qtyInput" name="quantity" value="1" min="1">
    <button type="button" onclick="stepQty(1)">+</button>
</div>

</div>

<div class="d-grid gap-2 action-buttons">

<a href="<%=request.getContextPath()%>/addCart?foodId=<%=food.getFoodId()%>"
   class="btn btn-danger">
    <i class="bi bi-cart-plus-fill"></i>
    Add To Cart
</a>

<%-- <a href="wishlist?id=<%=food.getFoodId()%>" class="btn btn-outline-danger">

<i class="bi bi-heart"></i>

Add To Wishlist

</a> --%>

</div>

</div>

</div>

</div>

<!-- Delivery -->

<div class="card delivery-card">

<div class="card-header text-white">

<i class="bi bi-truck"></i> Delivery Information

</div>

<div class="card-body">

<div class="delivery-item">
<i class="bi bi-clock-fill"></i>
Delivery in 30 Minutes
</div>

<div class="delivery-item">
<i class="bi bi-cash-coin"></i>
Cash On Delivery Available
</div>

<div class="delivery-item">
<i class="bi bi-patch-check-fill"></i>
Free Delivery Above ₹499
</div>

</div>

</div>

<!-- Related Products -->

<h3 class="section-heading">

Related Products

</h3>

<div class="row related g-4">

<%
if(relatedFoods != null && !relatedFoods.isEmpty()){
    for(Food rf : relatedFoods){
%>

<div class="col-md-4 col-sm-6">

<div class="card">

<img
src="<%=request.getContextPath()%>/images/<%=rf.getImage()%>"
class="card-img-top">

<div class="card-body">

<h5>

<%=rf.getFoodName()%>

</h5>

<p>

₹<%=rf.getPrice()%>

</p>

<a href="productDetails.jsp?id=<%=rf.getFoodId()%>" class="btn btn-danger">

View

</a>

</div>

</div>

</div>

<%
    }
}else{
%>

<div class="col-12">
    <p class="no-related">No related products found.</p>
</div>

<%
}
%>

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

<script>
function stepQty(delta){
    var input = document.getElementById('qtyInput');
    var val = parseInt(input.value, 10);
    if(isNaN(val)) val = 1;
    val += delta;
    if(val < 1) val = 1;
    input.value = val;
}
</script>

</body>
</html>
