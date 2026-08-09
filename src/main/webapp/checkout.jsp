<%@page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%@page import="java.util.List"%>
<%@page import="dao.CartDAO"%>
<%@page import="model.Cart"%>
<%@page import="model.User"%>

<%
User user=(User)session.getAttribute("user");

if(user==null){
    response.sendRedirect("../login.jsp");
    return;
}

CartDAO dao=new CartDAO();

List<Cart> cartList=dao.getCartItems(user.getId());

// Compute grand total ONCE, up front, before any HTML is rendered.
// This is what previously lived inside the render loop and caused
// the payment button / order-summary card to be duplicated per item.
double grandTotal=0;
for(Cart c : cartList){
    grandTotal += c.getPrice() * c.getQuantity();
}

String userName = (String) session.getAttribute("userName");

if(userName == null){
    response.sendRedirect("home.jsp");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Checkout | FoodExpress</title>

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

/* ---------------- Checkout Hero ---------------- */

.checkout-hero{
    background:linear-gradient(135deg,var(--primary-dark),var(--primary));
    padding:48px 0 90px;
    color:#fff;
    text-align:center;
    position:relative;
    overflow:hidden;
    padding: 18px 0 23px;
    margin-top: 1px;
}

.checkout-hero::after{
    content:"";
    position:absolute;
    inset:0;
    background:radial-gradient(circle at 20% 20%,rgba(255,255,255,.12),transparent 40%),
               radial-gradient(circle at 80% 80%,rgba(255,255,255,.1),transparent 45%);
}

.checkout-hero h2{
    position:relative;
    font-weight:800;
    font-size:2.1rem;
    margin-bottom:8px;
}

.checkout-hero p{
    position:relative;
    color:rgba(255,255,255,.9);
    font-size:15px;
    margin:0;
}

.checkout-wrap{
    margin-top: 65px;
    padding-bottom:60px;
}

/* Step indicator */

.step-track{
    display:flex;
    align-items:center;
    justify-content:center;
    gap:10px;
    margin-bottom:28px;
    flex-wrap:wrap;
}

.step{
    display:flex;
    align-items:center;
    gap:8px;
    font-size:13.5px;
    font-weight:600;
    color:rgba(255,255,255,.75);
}

.step .num{
    width:26px;
    height:26px;
    border-radius:50%;
    background:rgba(255,255,255,.18);
    display:flex;
    align-items:center;
    justify-content:center;
    font-size:12.5px;
}

.step.active{
    color:#fff;
}

.step.active .num{
    background:#fff;
    color:var(--primary);
}

.step-sep{
    width:30px;
    height:1.5px;
    background:rgba(255,255,255,.3);
}

/* ---------------- Cards ---------------- */

.card{
    border:none;
    border-radius:var(--radius);
    box-shadow:var(--shadow-md);
    overflow:hidden;
}

.card-header{
    background:#fff5f5;
    color:var(--primary-dark);
    font-size:17px;
    font-weight:700;
    border:none;
    padding:18px 22px;
    display:flex;
    align-items:center;
    gap:10px;
}

.card-header i{
    font-size:19px;
}

/* Customer details */

.detail-field{
    padding:12px 0;
    border-bottom:1px solid #f1f1f4;
}

.detail-field:last-of-type{
    border-bottom:none;
}

.detail-field label{
    display:block;
    font-size:12.5px;
    font-weight:600;
    text-transform:uppercase;
    letter-spacing:.4px;
    color:var(--muted);
    margin-bottom:4px;
}

.detail-field span{
    font-size:15px;
    font-weight:500;
    color:var(--ink);
}

.form-control{
    border-radius:10px;
    border:1.5px solid #eee;
    font-size:14.5px;
    padding:10px 14px;
    background:#fafafc;
}

.form-control:focus{
    border-color:var(--primary);
    box-shadow:0 0 0 4px rgba(220,53,69,.1);
    background:#fff;
}

.btn{
    border-radius:10px;
    font-weight:600;
    font-size:14.5px;
    padding:10px 18px;
    transition:.2s;
}

#editBtn{
    background:#fff8e6;
    border:1.5px solid var(--gold);
    color:#b8860b;
    width:100%;
}

#editBtn:hover{
    background:var(--gold);
    color:#5c4600;
}

#saveBtn{
    background:#198754;
    border:none;
    color:#fff;
    width:100%;
    box-shadow:0 8px 18px rgba(25,135,84,.28);
}

#saveBtn:hover{
    background:#146c43;
}

/* Payment button */

.payment-btn{
    display:inline-flex;
    align-items:center;
    justify-content:center;
    gap:12px;
    background:linear-gradient(135deg,var(--primary),var(--primary-dark));
    color:#fff;
    text-decoration:none;
    padding:15px 35px;
    font-size:17px;
    font-weight:600;
    border-radius:50px;
    box-shadow:0 8px 20px rgba(220,53,69,.35);
    transition:.3s ease;
    width:100%;
    border:none;
}

.payment-btn:hover{
    background:linear-gradient(135deg,var(--primary-dark),#8b1e2b);
    color:#fff;
    transform:translateY(-4px);
    box-shadow:0 12px 25px rgba(220,53,69,.45);
}

.payment-btn:active{
    transform:scale(.98);
}

.payment-btn i{
    font-size:20px;
}

/* Order summary table */

.food-img{
    width:70px;
    height:70px;
    border-radius:10px;
    object-fit:cover;
    box-shadow:0 4px 10px rgba(0,0,0,.1);
}

.table{
    margin-bottom:0;
}

.table thead th{
    background:#fff5f5;
    color:var(--primary-dark);
    white-space:nowrap;
    font-weight:700;
    font-size:13px;
    text-transform:uppercase;
    letter-spacing:.4px;
    border-bottom:2px solid #f4c7cb;
    padding:14px;
}

.table td{
    vertical-align:middle;
    padding:12px 14px;
    font-size:14.5px;
    border-color:#f1f1f4;
}

.table tbody tr:hover{
    background:#fffaf9;
}

.food-name-cell{
    font-weight:600;
}

.price-cell{
    color:var(--muted);
}

.total-cell{
    font-weight:700;
    color:var(--primary-dark);
}

/* Grand total */

.total-box{
    background:#fff5f5;
    border-radius:14px;
    padding:20px 24px;
    margin-top:20px;
    display:flex;
    align-items:center;
    justify-content:space-between;
    flex-wrap:wrap;
    gap:10px;
}

.total-box span{
    font-size:14.5px;
    font-weight:600;
    color:var(--muted);
    text-transform:uppercase;
    letter-spacing:.4px;
}

.total{
    font-size:30px;
    color:var(--primary-dark);
    font-weight:800;
    margin:0;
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

.col-md-4,
.col-md-8{
    margin-bottom:20px;
}

.card-header{
    justify-content:center;
    text-align:center;
}

.total-box{
    flex-direction:column;
    text-align:center;
}

.total{
    font-size:28px;
}

.food-img{
    width:60px;
    height:60px;
}
}

@media(max-width:768px){

    .footer{
        text-align:center;
    }

    .social-icons{
        margin-bottom:20px;
    }

    .checkout-hero{
        padding:38px 0 100px;
    }

    .checkout-hero h2{
        font-size:1.6rem;
    }

    .checkout-wrap{
        margin-top: 65px;
    }

    .step-track{
        gap:6px;
    }

    .step span.label{
        display:none;
    }

    .step-sep{
        width:18px;
    }
}

@media(max-width:576px){

.navbar-brand img{
    width:150px;
    height:auto;
}

.table{
    font-size:12.5px;
}

.card-header{
    font-size:16px;
}

.payment-btn{
    font-size:15px;
    padding:14px 22px;
}

.footer{
    text-align:center;
}

.checkout-hero h2{
    font-size:1.35rem;
}

}

</style>

</head>

<body>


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

<!-- Hero Header -->

<div class="checkout-hero">
    <div class="container">
        <h2><i class="bi bi-bag-check-fill"></i>&nbsp; Checkout</h2>
        <p>Review your order and confirm delivery details.</p>

        <div class="step-track">
            <div class="step active">
                <span class="num">1</span>
                <span class="label">Cart</span>
            </div>
            <div class="step-sep"></div>
            <div class="step active">
                <span class="num">2</span>
                <span class="label">Checkout</span>
            </div>
            <div class="step-sep"></div>
            <div class="step">
                <span class="num">3</span>
                <span class="label">Payment</span>
            </div>
        </div>
    </div>
</div>

<div class="container checkout-wrap">

<div class="row">

<!-- Customer Details -->

<div class="col-md-4">

<div class="card">

<div class="card-header">

<i class="bi bi-person-fill"></i>

Customer Details

</div>

<div class="card-body">

<form action="<%=request.getContextPath()%>/updateUser" method="post">

<input type="hidden" name="userId" value="<%=user.getId()%>">

<div class="detail-field">
    <label>Name</label>

    <span id="nameText"><%=user.getName()%></span>

    <input type="text"
           id="nameInput"
           name="name"
           class="form-control d-none"
           value="<%=user.getName()%>">
</div>

<div class="detail-field">
    <label>Email</label>

    <span id="emailText"><%=user.getEmail()%></span>

    <input type="email"
           id="emailInput"
           name="email"
           class="form-control d-none"
           value="<%=user.getEmail()%>">
</div>

<div class="detail-field">
    <label>Mobile</label>

    <span id="mobileText"><%=user.getMobile()%></span>

    <input type="text"
           id="mobileInput"
           name="mobile"
           class="form-control d-none"
           value="<%=user.getMobile()%>">
</div>

<div class="detail-field">

<label>Delivery Address</label>

<p id="addressText" class="mb-0">
    <%=user.getAddress()%>
</p>

<textarea
id="addressInput"
name="address"
class="form-control d-none"
rows="4"><%=user.getAddress()%></textarea>

</div>

<div class="mt-3">

<button type="button"
        id="editBtn"
        class="btn">

<i class="bi bi-pencil-square"></i>

Update

</button>

<button type="submit"
        id="saveBtn"
        class="btn d-none">

<i class="bi bi-check-circle-fill"></i>

Save

</button>

</div>

</form>

</div>

</div>

<!-- Proceed to Payment: rendered ONCE, using the pre-computed grandTotal -->
<div class="mt-4">

<form action="<%=request.getContextPath()%>/RazorpayServlet" method="post">

<input type="hidden" name="amount" value="<%= (int) grandTotal %>">

<button type="submit" class="payment-btn">

<i class="bi bi-credit-card-2-front-fill"></i>

Proceed To Payment

<i class="bi bi-arrow-right-circle-fill"></i>

</button>

</form>

</div>

</div>
<!-- /col-md-4 -->


<!-- Order Summary -->

<div class="col-md-8">

<div class="card">

<div class="card-header">

<i class="bi bi-cart-fill"></i>

Order Summary

</div>

<div class="card-body">

<div class="table-responsive">

<table class="table table-hover">

<thead>

<tr>

<th>Image</th>

<th>Food</th>

<th>Price</th>

<th>Qty</th>

<th>Total</th>

</tr>

</thead>

<tbody>

<%
// Only the row itself repeats per cart item — everything around it
// (headers, card, payment button) is now printed exactly once.
for(Cart c : cartList){

    double total = c.getPrice() * c.getQuantity();
%>

<tr>

<td>

<img
src="<%=request.getContextPath()%>/images/<%=c.getImage()%>"
class="food-img">

</td>

<td class="food-name-cell">

<%=c.getFoodName()%>

</td>

<td class="price-cell">

&#8377; <%=String.format("%.2f",c.getPrice())%>

</td>

<td>

<%=c.getQuantity()%>

</td>

<td class="total-cell">

&#8377; <%=String.format("%.2f",total)%>

</td>

</tr>

<%
}
%>

</tbody>

</table>

</div>

<div class="total-box">

<span>Grand Total</span>

<h2 class="total">

&#8377; <%=String.format("%.2f",grandTotal)%>

</h2>

</div>

</div>

</div>

</div>
<!-- /col-md-8 -->

</div>

</div>


<!-- Footer -->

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

document.getElementById("editBtn").onclick=function(){

    document.getElementById("nameText").classList.add("d-none");
    document.getElementById("emailText").classList.add("d-none");
    document.getElementById("mobileText").classList.add("d-none");
    document.getElementById("addressText").classList.add("d-none");

    document.getElementById("nameInput").classList.remove("d-none");
    document.getElementById("emailInput").classList.remove("d-none");
    document.getElementById("mobileInput").classList.remove("d-none");
    document.getElementById("addressInput").classList.remove("d-none");

    document.getElementById("editBtn").classList.add("d-none");
    document.getElementById("saveBtn").classList.remove("d-none");

};

</script>

</body>
</html>
 