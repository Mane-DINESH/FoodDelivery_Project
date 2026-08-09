<%@page import="java.util.List"%>
<%@page import="dao.OrderDAO"%>
<%@page import="model.OrderDetails"%>
<%@page import="model.User"%>

<%
User user = (User) session.getAttribute("user");

if (user == null) {
    response.sendRedirect("../login.jsp");
    return;
}

OrderDAO dao = new OrderDAO();
List<OrderDetails> orderList = dao.getOrdersByUser1(user.getId());
%>

<%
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
<title>My Orders | FoodExpress</title>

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

/* ---------------- Orders Hero ---------------- */

.orders-hero{
    background:linear-gradient(135deg,var(--primary-dark),var(--primary));
    padding:15px 0 15px;
    color:#fff;
    text-align:center;
    position:relative;
    overflow:hidden;
        margin-top: 3px;
}

.orders-hero::after{
    content:"";
    position:absolute;
    inset:0;
    background:radial-gradient(circle at 20% 20%,rgba(255,255,255,.12),transparent 40%),
               radial-gradient(circle at 80% 80%,rgba(255,255,255,.1),transparent 45%);
}

.orders-hero h2{
    position:relative;
    font-weight:800;
    font-size:2.2rem;
    margin-bottom:8px;
}

.orders-hero p{
    position:relative;
    color:rgba(255,255,255,.9);
    font-size:15px;
    margin:0;
}

.orders-wrap{
     margin-top: 40px;
    padding-bottom:60px;
}

/* ---------------- Empty State ---------------- */

.empty-orders{
    background:#fff;
    border-radius:var(--radius);
    box-shadow:var(--shadow-md);
    text-align:center;
    padding:60px 24px;
}

.empty-orders i{
    font-size:56px;
    color:#f4b8bd;
    margin-bottom:16px;
    display:inline-block;
}

.empty-orders h4{
    font-weight:700;
    margin-bottom:6px;
}

.empty-orders p{
    color:var(--muted);
    font-size:14.5px;
    margin-bottom:22px;
}

/* ---------------- Order Card ---------------- */

.order-card{
    border:none;
    border-radius:var(--radius);
    overflow:hidden;
    margin-bottom:22px;
    box-shadow:var(--shadow-sm);
    transition:.25s;
}

.order-card:hover{
    transform:translateY(-4px);
    box-shadow:var(--shadow-md);
}

.order-card .card-body{
    padding:26px;
}

.food-img{
    width:150px;
    height:150px;
    object-fit:cover;
    border-radius:14px;
    box-shadow:0 6px 16px rgba(0,0,0,.1);
}

.order-food-name{
    font-weight:700;
    font-size:1.3rem;
    color:var(--ink);
    margin-bottom:0;
}

.order-divider{
    border-top:1px solid #f1f1f4;
    margin:16px 0;
}

.delivery-title{
    font-size:13px;
    font-weight:700;
    text-transform:uppercase;
    letter-spacing:.4px;
    color:var(--primary);
    display:flex;
    align-items:center;
    gap:6px;
    margin-bottom:10px;
}

.delivery-info p{
    font-size:14px;
    margin-bottom:4px;
    color:var(--ink);
}

.delivery-info p strong{
    color:var(--muted);
    font-weight:600;
}

.delivery-pending{
    display:flex;
    align-items:center;
    gap:8px;
    color:var(--muted);
    font-size:13.5px;
    background:#f8f9fa;
    border-radius:10px;
    padding:10px 12px;
}

/* Right column details */

.detail-row{
    display:flex;
    justify-content:space-between;
    align-items:center;
    padding:6px 0;
    font-size:14.5px;
}

.detail-row .label{
    color:var(--muted);
    font-weight:500;
}

.detail-row .value{
    color:var(--ink);
    font-weight:600;
    text-align:right;
}

.price{
    color:var(--primary-dark);
    font-size:20px;
    font-weight:800;
}

.badge{
    font-size:13px;
    font-weight:600;
    padding:7px 14px;
    border-radius:50px;
}

.order-actions{
    margin-top:16px;
}

.btn-outline-danger{
    border-radius:10px;
    font-weight:600;
    font-size:14px;
    padding:10px;
    border:1.5px solid var(--primary);
    transition:.2s;
}

.btn-outline-danger:hover{
    background:var(--primary);
    color:#fff;
    transform:translateY(-2px);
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

/* ================= RESPONSIVE ================= */

@media(max-width:991px){

    .order-card .row > div{
        margin-bottom:18px;
    }

    .order-card .row > div:last-child{
        margin-bottom:0;
    }

    .food-img{
        width:130px;
        height:130px;
    }
}

@media(max-width:768px){

    .footer{ text-align:center; }

    .orders-hero{
        padding:40px 0 96px;
    }

    .orders-hero h2{
        font-size:1.7rem;
    }

    .orders-wrap{
        margin-top:-66px;
    }

    .order-card .card-body{
        padding:20px;
        text-align:center;
    }

    .order-card .row{
        text-align:left;
    }

    .food-img{
        width:100%;
        max-width:220px;
        height:160px;
        margin-bottom:6px;
    }

    .order-food-name{
        font-size:1.1rem;
    }

    .detail-row{
        text-align:left;
    }
}

@media(max-width:480px){

    .orders-hero h2{
        font-size:1.4rem;
    }

    .food-img{
        height:140px;
    }

    .price{
        font-size:18px;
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

<div class="orders-hero">
    <div class="container">
        <h2><i class="bi bi-bag-check-fill"></i>&nbsp; My Orders</h2>
        <p>Track and manage all your past orders.</p>
    </div>
</div>

<div class="container orders-wrap">

<%
if(orderList == null || orderList.isEmpty()){
%>

<div class="empty-orders">
    <i class="bi bi-bag-x"></i>
    <h4>No Orders Found</h4>
    <p>You haven't placed any orders yet. Start exploring our menu!</p>
    <a href="Food.jsp" class="btn btn-danger">
        <i class="bi bi-grid-fill"></i> Browse Menu
    </a>
</div>

<%
}else{

for(OrderDetails order : orderList){
%>

<div class="card order-card">

<div class="card-body">

<div class="row align-items-center">

<div class="col-md-3 text-center">

<img
src="<%=request.getContextPath()%>/images/<%=order.getImage()%>"
class="food-img">

</div>

<div class="col-md-5">

<h3 class="order-food-name">
<%=order.getFoodName()%>
</h3>

<div class="order-divider"></div>

<div class="delivery-title">
    <i class="bi bi-scooter"></i>
    Delivery Boy Details
</div>

<%
if(order.getDeliveryBoyName() != null){
%>

<div class="delivery-info">

<p>
    <strong>Name :</strong>
    <%=order.getDeliveryBoyName()%>
</p>

<p>
    <strong>Contact :</strong>
    <%=order.getDeliveryBoyMobile()%>
</p>

</div>

<%
}else{
%>

<div class="delivery-pending">
    <i class="bi bi-clock-history"></i>
    Delivery Boy Not Assigned Yet
</div>

<%
}
%>

</div>

<div class="col-md-4">

<div class="detail-row">
<span class="label">Total Price</span>
<span class="value price">
&#8377; <%=String.format("%.2f",order.getTotalPrice())%>
</span>
</div>

<div class="detail-row">
<span class="label">Payment</span>
<span class="value"><%=order.getPaymentType()%></span>
</div>

<div class="detail-row">
<span class="label">Order Date</span>
<span class="value"><%=order.getOrderDate()%></span>
</div>

<div class="detail-row">
<span class="label">Status</span>
<span class="value">

<%
String status = order.getOrderStatus();

if("Placed".equals(status)){
%>

<span class="badge bg-secondary">Placed</span>

<%
}else if("Preparing".equals(status)){
%>

<span class="badge bg-warning text-dark">Preparing</span>

<%
}else if("Out For Delivery".equals(status)){
%>

<span class="badge bg-primary">Out For Delivery</span>

<%
}else if("Delivered".equals(status)){
%>

<span class="badge bg-success">Delivered</span>

<%
}else{
%>

<span class="badge bg-danger">Cancelled</span>

<%
}
%>

</span>
</div>

<div class="d-grid gap-2 order-actions">

    <%-- <a href="trackOrder.jsp?id=<%=order.getOrderId()%>"
       class="btn btn-danger">
        <i class="bi bi-geo-alt-fill"></i>
        Track Order
    </a> --%>

    <a href="<%=request.getContextPath()%>/DeleteOrderServlet?orderId=<%=order.getOrderId()%>"
       class="btn btn-outline-danger"
       onclick="return confirm('Are you sure you want to delete this order?');">

        <i class="bi bi-trash-fill"></i>
        Delete Order

    </a>

</div>

</div>

</div>

</div>

</div>

<%
}
}
%>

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

<li><a href="./Myorders.jsp">My Orders</a></li>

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
