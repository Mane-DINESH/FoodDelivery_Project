<%@page import="java.util.List"%>
<%@page import="dao.CartDAO"%>
<%@page import="model.Cart"%>

<%@page import="model.User"%>

<%
User user = (User)session.getAttribute("user");

if(user == null){
    response.sendRedirect("../login.jsp");
    return;
}

int userId = user.getId();

CartDAO dao = new CartDAO();
List<Cart> cartList = dao.getCartItems(userId);

double total = 0;

List<Cart> allCartItems = dao.getCartItems(userId);

//Pagination
int recordsPerPage = 10;
int currentPage = 1;

if(request.getParameter("page") != null){
 currentPage = Integer.parseInt(request.getParameter("page"));
}

int totalRecords = allCartItems.size();
int totalPages = (int)Math.ceil((double)totalRecords / recordsPerPage);

int start = (currentPage - 1) * recordsPerPage;
int end = start + recordsPerPage;

if(end > totalRecords){
 end = totalRecords;
}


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
<title>My Cart | FoodExpress</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<link rel="stylesheet"
href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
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
.navbar-brand img{ border-radius:6px; }

/* ---- Page header ---- */
.page-toolbar{
    max-width:1100px;
    margin:36px auto 0;
    padding:0 16px;
    display:flex;
    justify-content:flex-end;
}

.btn-orders{
    background:#fff;
    border:1px solid var(--border);
    color:var(--primary);
    font-weight:600;
    font-size:13.5px;
    padding:9px 18px;
    border-radius:10px;
    display:inline-flex;
    align-items:center;
    gap:6px;
    transition:.2s;
}
.btn-orders:hover{
    background:var(--primary);
    color:#fff;
    border-color:var(--primary);
}

.page-wrap{
    max-width:1100px;
    margin:0 auto;
    padding:16px 16px 40px;
}

.panel{
    background:#fff;
    border:1px solid var(--border);
    border-radius:18px;
    overflow:hidden;
}

.panel-header{
    background:linear-gradient(135deg,var(--primary-dark),var(--primary));
    color:#fff;
    padding:20px 24px;
    display:flex;
    align-items:center;
    gap:10px;
}
.panel-header h3{
    margin:0;
    font-size:20px;
    font-weight:700;
}

.panel-body{ padding:24px; }

/* ---- Cart table ---- */
.table-wrap{ overflow-x:auto; }

table.cart-table{
    width:100%;
    border-collapse:separate;
    border-spacing:0;
    min-width:640px;
}

table.cart-table thead th{
    background:#f8f9fc;
    color:var(--muted);
    font-size:11.5px;
    text-transform:uppercase;
    letter-spacing:.04em;
    font-weight:700;
    padding:12px 14px;
    border-bottom:1px solid var(--border);
    white-space:nowrap;
}

table.cart-table tbody td{
    padding:14px;
    border-bottom:1px solid var(--border);
    vertical-align:middle;
    font-size:14.5px;
}
table.cart-table tbody tr:last-child td{ border-bottom:none; }
table.cart-table tbody tr:hover{ background:#fafbfd; }

.food-thumb{
    width:80px;
    height:80px;
    object-fit:cover;
    border-radius:12px;
}

.food-name{ font-weight:700; }

.price-cell{
    font-weight:700;
    color:var(--primary);
}

.qty-pill{
    display:inline-flex;
    align-items:center;
    justify-content:center;
    min-width:32px;
    padding:4px 10px;
    background:var(--primary-light);
    color:var(--primary-dark);
    border-radius:20px;
    font-weight:700;
    font-size:13px;
}

.btn-remove{
    background:#fdeceb;
    color:var(--primary);
    border:none;
    font-weight:600;
    font-size:13px;
    padding:7px 16px;
    border-radius:9px;
    transition:.2s;
}
.btn-remove:hover{
    background:var(--primary);
    color:#fff;
}

.empty-cart{
    text-align:center;
    padding:60px 20px;
    color:var(--muted);
}
.empty-cart i{
    font-size:48px;
    color:#d7dbe6;
    display:block;
    margin-bottom:14px;
}

/* ---- Summary bar ---- */
.summary-bar{
    display:flex;
    flex-wrap:wrap;
    align-items:center;
    justify-content:space-between;
    gap:16px;
    margin-top:20px;
    padding-top:20px;
    border-top:1px solid var(--border);
}

.total-label{
    color:var(--muted);
    font-size:13px;
    font-weight:600;
    text-transform:uppercase;
    letter-spacing:.03em;
    margin-bottom:2px;
}

.total-amount{
    font-size:28px;
    font-weight:800;
    color:var(--primary);
}

.btn-checkout{
    background:linear-gradient(135deg,var(--primary),var(--primary-dark));
    color:#fff;
    font-weight:700;
    font-size:15px;
    padding:13px 30px;
    border-radius:12px;
    border:none;
    box-shadow:0 8px 20px rgba(229,57,53,.3);
    transition:.2s;
}
.btn-checkout:hover{
    color:#fff;
    transform:translateY(-2px);
    box-shadow:0 12px 24px rgba(229,57,53,.4);
}

/* ---- Footer bar under cart ---- */
.cart-footer-bar{
    max-width:1100px;
    margin:24px auto 0;
    padding:0 16px;
    display:flex;
    flex-wrap:wrap;
    align-items:center;
    justify-content:center;
    gap:24px;
}

.cart-count{
    font-size:14px;
    color:var(--muted);
}
.cart-count b{ color:var(--primary); }

/* pagination */
.pagination .page-link{
    color:var(--primary);
    border-radius:8px;
    margin:0 3px;
    border:1px solid var(--border);
}
.pagination .page-item.active .page-link{
    background:var(--primary);
    border-color:var(--primary);
    color:#fff;
}
.pagination .page-link:hover{
    background:var(--primary-light);
    color:var(--primary-dark);
}

/* ---- Footer ---- */
.footer{
    background:linear-gradient(135deg,#b71c1c,#d32f2f,#e53935);
    color:#fff;
    padding:60px 0 20px;
    margin-top:70px;
}
.footer-logo img{ border-radius:6px; background:#fff; padding:6px 10px; }
.footer-text{ color:#f8f9fa; line-height:26px; font-size:14.5px; margin-top:16px; }
.footer h5{
    color:#fff; margin-bottom:20px; font-weight:bold;
    border-bottom:2px solid var(--gold); display:inline-block; padding-bottom:5px; font-size:16px;
}
.footer-links{ list-style:none; padding:0; }
.footer-links li{ margin-bottom:12px; }
.footer-links a{ color:#ffffff; text-decoration:none; transition:.3s; font-size:14.5px; }
.footer-links a:hover{ color:var(--gold); padding-left:6px; }
.footer p{ color:#f8f9fa; margin-bottom:12px; font-size:14.5px; }
.footer p i{ color:var(--gold); margin-right:10px; }
.social-icons{ margin-top:20px; }
.social-icons a{
    width:42px; height:42px; display:inline-flex; justify-content:center; align-items:center;
    border-radius:50%; background:rgba(255,255,255,.15); color:white; margin-right:10px;
    font-size:18px; transition:.3s;
}
.social-icons a:hover{ background:var(--gold); color:var(--primary-dark); transform:translateY(-6px); }
.footer hr{ border:1px solid rgba(255,255,255,.25); }
.copyright{ text-align:center; color:#fff; font-size:14px; margin-top:20px; }

@media(max-width:768px){
    .footer{ text-align:center; }
    .summary-bar{ flex-direction:column; align-items:stretch; text-align:center; }
    .btn-checkout{ width:100%; }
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

<a class="nav-link fw-bold text-white"
href="#"
role="button"
data-bs-toggle="dropdown">

<i class="bi bi-person-circle"></i>

<%=userName%>

</a>

</li>

</ul>

</div>

</div>

</nav>

<div class="page-toolbar">
    <a href="myOrders.jsp" class="btn-orders">
        <i class="bi bi-bag-check"></i> My Orders
    </a>
</div>

<div class="page-wrap">

<div class="panel">

<div class="panel-header">
    <i class="bi bi-cart-fill fs-4"></i>
    <h3>My Cart</h3>
</div>

<div class="panel-body">

<% if(cartList == null || cartList.isEmpty()){ %>

    <div class="empty-cart">
        <i class="bi bi-cart-x"></i>
        Your cart is empty. Go add something delicious!
    </div>

<% } else { %>

<div class="table-wrap">
<table class="cart-table">

<thead>
<tr>
<th>Image</th>
<th>Food</th>
<th>Price</th>
<th>Qty</th>
<th>Total</th>
<th>Action</th>
</tr>
</thead>

<tbody>
<%

for(Cart c:cartList){

double sub=c.getPrice()*c.getQuantity();

total+=sub;

%>

<tr>

<td>
<img
src="<%=request.getContextPath()%>/images/<%=c.getImage()%>"
class="food-thumb">
</td>

<td class="food-name"><%=c.getFoodName()%></td>

<td class="price-cell">&#8377; <%=String.format("%.2f", c.getPrice())%></td>

<td><span class="qty-pill"><%=c.getQuantity()%></span></td>

<td class="price-cell">&#8377;<%=String.format("%.2f", sub)%></td>

<td>
<a href="<%=request.getContextPath()%>/removeCart?id=<%=c.getCartId()%>"
   class="btn btn-remove"
   onclick="return confirm('Are you sure you want to remove this item?')">
    <i class="bi bi-trash3"></i> Remove
</a>
</td>

</tr>

<%
}
%>

</tbody>
</table>
</div>

<div class="summary-bar">
    <div>
        <div class="total-label">Grand Total</div>
        <div class="total-amount">&#8377;<%=String.format("%.2f", total)%></div>
    </div>

    <a href="checkout.jsp" class="btn btn-checkout">
        Proceed To Checkout <i class="bi bi-arrow-right ms-1"></i>
    </a>
</div>

<% } %>

</div>
</div>

<div class="cart-footer-bar">

    <div class="cart-count">
        Total Cart Items : <b><%=totalRecords%></b>
    </div>

    <% if(totalPages > 1){ %>
    <nav>
        <ul class="pagination mb-0">

            <% if(currentPage > 1){ %>
                <li class="page-item">
                    <a class="page-link" href="cart.jsp?page=<%=currentPage-1%>">Previous</a>
                </li>
            <% } %>

            <% for(int i=1;i<=totalPages;i++){ %>
                <li class="page-item <%= (i==currentPage) ? "active" : "" %>">
                    <a class="page-link" href="cart.jsp?page=<%=i%>"><%=i%></a>
                </li>
            <% } %>

            <% if(currentPage < totalPages){ %>
                <li class="page-item">
                    <a class="page-link" href="cart.jsp?page=<%=currentPage+1%>">Next</a>
                </li>
            <% } %>

        </ul>
    </nav>
    <% } %>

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

</body>

</html>
